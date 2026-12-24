/* The 0.9.5 links in HTML remain functional without JavaScript or GitHub API. */
(() => {
  'use strict';
  const repo = 'https://github.com/Hieu-nguyen-lhu/pipqu-downloads';
  const api = 'https://api.github.com/repos/Hieu-nguyen-lhu/pipqu-downloads/releases?per_page=10';
  const version = (tag, pre) => {
    if (typeof tag !== 'string' || tag.length > 32 || typeof pre !== 'boolean') return;
    const m = /^v?(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)(?:-([a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*))?$/.exec(tag);
    if (!m || (m[4] && !pre)) return;
    const ids = m[4] ? m[4].split('.') : pre ? ['beta'] : [];
    if (ids.some(id => /^0\d+$/.test(id))) return;
    return { core: m.slice(1,4).map(BigInt), ids };
  };
  const cmp = (a,b) => {
    for (let i=0;i<3;i++) if(a.core[i] !== b.core[i]) return a.core[i] > b.core[i] ? 1 : -1;
    if (!a.ids.length || !b.ids.length) return Math.sign(b.ids.length - a.ids.length);
    for (let i=0;i<Math.min(a.ids.length,b.ids.length);i++) {
      const x=a.ids[i], y=b.ids[i]; if(x===y) continue;
      const xn=/^\d+$/.test(x), yn=/^\d+$/.test(y);
      if(xn!==yn) return xn ? -1 : 1;
      return xn ? (BigInt(x)>BigInt(y)?1:-1) : (x>y?1:-1);
    }
    return Math.sign(a.ids.length-b.ids.length);
  };
  function official(r) {
    if (!r || r.draft!==false || !Array.isArray(r.assets)) return;
    const v=version(r.tag_name,r.prerelease);
    if (!v || r.html_url!==repo+'/releases/tag/'+r.tag_name) return;
    const full=r.tag_name.replace(/^v/,''), plain=v.core.join('.');
    const asset = names => r.assets.find(a => a && names.includes(a.name) && a.state==='uploaded' &&
      Number.isSafeInteger(a.size) && a.size>0 && a.browser_download_url===repo+'/releases/download/'+r.tag_name+'/'+a.name);
    const names=suffix=>[full,plain].map(n=>'Pipqu-'+n+'-'+suffix);
    const setup=asset(names('Setup.exe')), zip=asset(names('Portable.zip'));
    // Never split the installer and portable CTAs between two releases.
    if (!setup || !zip) return;
    const sums=asset(names('SHA256SUMS.txt'));
    return {v, full, setup, zip, sums, page:repo+'/releases/tag/'+r.tag_name, pre:r.prerelease};
  }
  async function refresh() {
    const c=new AbortController(), timer=setTimeout(()=>c.abort(),4500);
    try {
      const resp=await fetch(api,{credentials:'omit',referrerPolicy:'no-referrer',redirect:'error',signal:c.signal});
      if (!resp.ok || +resp.headers.get('content-length')>524288) return;
      const raw=await resp.text(); if (raw.length>524288) return;
      const rows=JSON.parse(raw); if (!Array.isArray(rows)) return;
      const best=rows.slice(0,10).map(official).filter(Boolean).sort((a,b)=>cmp(b.v,a.v))[0];
      if(!best || cmp(best.v,version('v0.9.5',true))<=0) return;
      document.querySelector('#setup').href=best.setup.browser_download_url;
      document.querySelector('#portable').href=best.zip.browser_download_url;
      const badge=best.full + (best.pre?' Beta':'');
      document.querySelectorAll('[data-download-version]').forEach(el=>{el.textContent=badge});
      document.querySelector('#package-note').textContent='Bản cài đặt khoảng '+Math.round(best.setup.size/1048576)+' MiB · Windows x64';
      document.querySelector('#checksum').href=best.sums?best.sums.browser_download_url:best.page;
      document.querySelector('#checksum').textContent=best.sums?'SHA-256':'Thông tin bản phát hành';
    } catch { /* Current verified packages remain available. */ } finally { clearTimeout(timer); }
  }
  refresh();
})();

