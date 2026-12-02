Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197068;
	b=wiGP23ucPpF40gEwNUqLXNx/sX8vqFFXhI3mtZv86hBpmStxpkrOe8nHRnh5dNz2L6Oh
	 ruHNVH1jBphbYaWLGTVk/NnnSjBNPLicEEcVQ1nPDpp6aCjJlgAnE7gNANqVVY9SZVfUk
	 ZJL4BxWlSEOJF6eRWWBZg1R8pvN1SF0t6twOjBaeUQmQuP8c79wZ3RRknXbUvGV/gipLJ
	 gpGBbi26RW2XnW3wZ5Ap1q4g/vdTuhUs19Ih1xQXm8YMpMSGd1Uf5nEsHhVwsJHWnH2zN
	 hvNw7xMMKXnSylRB1LfRzXU1xvsH//LP2aAbA497XyfKUlkkfRP6Y/4YAINw3i5yIgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=flDAmizYFGkqEh8MRJRVIhZQ03Ywe4C2wpKfIyuXcq8=;
	b=ptBCHSt6Exi69rrFCL/bAM9uHcvzABNi5HZz6AJSkFDHS5OiSr2ZoRjFzyTGxRPR0LwJ
	 +TVgjJNcTYFFrmAewUK/K7ItH0nnivtHmDUqfrDUezBE0BfOU5UPsms12B1f9oh8fM3fc
	 MwOPe5PwKNG/Aimixc9wyLCwcbuffZfnhYTm0GI62J7a/2jDD4cE2q+OnSvMvnpUvN+G3
	 kaN2orysnqLCgNgTR8xq0hcA9aNlW04w5vWZJjPOH6IVM6MAXb+zX4aP6xCU2fnX7UU+o
	 41sL2YJ1hcDixe2aYsOobH2C2MXGQpnLxCNxZIAhd2Tvq5/5FFvodekUkmOydIgw71g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldB2JDiK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B688E606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B688E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldB2JDiK
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8058200f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:37:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197066; cv=none;
        d=google.com; s=arc-20260327;
        b=nt7YOEUdwt8pgPCw1zn+addztf44TYGpBvBTdddDu8RAXKM+QkoGZ4B+g54Fg+CNVv
         fJmdr3psh33ljVTKy7qLSQSHzEgZNCwmsIPiddjzBewD89w1h+/tY4bxmXZm1PE+NHJd
         IPUwZa30LiozdSjpHEEeUcGGpBuDoCGlAurL7IKIOlkB2Out5M3SGwNqjzs3DBsyzeFp
         4hr3QuI6al5oex8OaFJRs0gc2vTTT8qK7WMnN/GTr6N2V4CMYKXuh2uShKnytpA1y55d
         m1D3kGKHPJ/uQBaaVxYEnQLl4fAu83xvB9P9SgpOL/UIc/8bg4L3PEpTBQgdP4dx6tU3
         SD+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=flDAmizYFGkqEh8MRJRVIhZQ03Ywe4C2wpKfIyuXcq8=;
        fh=ngsr/j7u83uJrCrlBi2T4vpLaKePAz8OfhLf3xT/6KM=;
        b=dbCdDI7v+hqAQru7nEky5dvCOjC3Ljyuw6mViTG8bmAVeaU2UmZA6Xo1dneQdZXJs7
         LAC9VoSMTY3UwJwweS+1S23mEuLepUb299wNmBRqcebi5SCashv590PCpXI5gPrNCsbW
         pPjLLkdmYecBFxWQBmXav98ChyTGPAqQEWRwkEFxQcSeDyU0RAbHz8DNx79Wzd5Iw289
         a4h+ojLDfTxgPFw0lLtE8CSKrwCcLZk73KWrfeyWsJN2JcvSPXPUAzveWZOYJL0JQPKL
         gZcD+5YKI3HAmYjpcPal+rArHjo3yTeJqDggQQ/FzNTWP9kwbQ5FsjZclKQkVMnbDOP9
         cekw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197066; x=1796801866; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=flDAmizYFGkqEh8MRJRVIhZQ03Ywe4C2wpKfIyuXcq8=;
        b=ldB2JDiKvUkboVwtoTqA2pX9ow+cp2PoQm2sltlg8krfp2R7I6ksmTRFXcVRC8wJca
         y9+ICvNOy8BJNmizteJwaYsFmPC4MVBTut641SiZaZpfSATf5zzD2ejY4yX47r1Blskz
         bB2fAEwTKFo0IRNsenXwgswbvmv35eF6Fm6PRo9O9fyzspJAnLAlNyJmObRsFWCiJQDF
         ZP02AVgEB6HoIBQJWXM7J2mCD4cLtOcT/nCCsyg/Sb7IDuYGTPVx/wXmtESetBqwoQsM
         orC63fF5DqJBO4pq6w7ImIYmDL6ZKB48HIOvgokCWPfX8KnGLstMj9MRV4PAkT6hLrGB
         zeTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197066; x=1796801866;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=flDAmizYFGkqEh8MRJRVIhZQ03Ywe4C2wpKfIyuXcq8=;
        b=V5e9FeGdtPrfoszdSgKrRDFqFGQ7iO8N5JgvyzbkDpIGcwdqgcxdi29/sIBQxmxtYb
         hGQuu8CIp0PDPgb3X1O84WjfwdIzgOJ9+zA15D2GesAX3b3IpxeXqOG+iBT38LUpaQRj
         n830ZxciL2K/MLJon0T+ORScInHeVc6cuIgwkHWcpzDx0uOB8gfnPeyjxuG1nGU3odlK
         7KvUyJnTFvuLWGEb3Wxad0ZuKL8/KHkrR5QPJKX6qzToC0KfoBfOymkPia4t1TyCWafl
         kpKKN8qvuI+dYwrLeZBch0XTf+32+4nCGj1b6gIF8FBTljvuolzxUdUDQordT47+Vl9i
         8nAA==
X-Forwarded-Encrypted: i=1; AL+hErFB+TcQeN9VADctIBz66/bSFsa2JsQ8nnuzFglhKA1SbmPn5EZzYgmnP+KPVlJI8qKcdrErg7lw5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/qo7r43pKKMVGPBQZAdLph7wAz0A9ZHQi07fNIRfhzzv8jLjx8
	VClYWu9p71LA4mtaCuO5OVkuws10IWJtd1fb4BrWRI5yS7jQlX8HP+9bP/B1PjlcrQe0OH9JSRw
	U6zNn+JohORUbwuGfyAm6PJWqYpXRF/w=
X-Gm-Gg: AZFdTZe967+uEeK1Mp9ORynz9Wanqrvvuu8Ya+N7FdjsOBkjZUrUX5tX2Hr/zS9k4jL
	tg0V233681smu2i+xPD6wpNoc8Zd6dN9klvu0F5XkLYB7ctXUCvBpU4BorvgVBAtAgJ2bcZ89cf
	iPDbxv1wMwJmfZ7hAOWvl7fTAk15OyXrTIru02J3u3s/Rd/Tb7sc4h+GcL01S9woPz1rT3WOG5V
	FAX+yFy+vi13ABXSh6FYFtNnKeTAK08ZYCEcmLBFHbhVRjV/OufYp51HyLrsvRxZBQgCF/TkBKX
	RoGgmzvkX6oOC7itQSlSZJ8b4yse6KrM0AvoauER4FHk+98NSh6HNgGgAfXOujkdNZwL7L01yEE
	IADsmhJLdtZOMfXUPiT03NJ/ni4dfDqrTOLKX0fpKD1X4XtIqL1Vy6Da5feWU+N02/G+dZe5U
X-Received: by 2002:a05:6000:298e:20b0:488:7496:15b5 with SMTP id
 ffacd0b85a97d-4abb4c7ab74mr54689278f8f.47.1796197066022; Tue, 01 Dec 2026
 23:37:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 02:37:45 -0500
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Poil Zero <poilandgginchi@gmail.com>
In-Reply-To: <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
References: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
 <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 02:37:45 -0500
X-Gm-Features: Aa3M54ptmhH1qgBb_C4rE-z1tMn5qoHhAFp-y9O3iCEAWTdSEOplKlOMVHSj-_Q
Message-ID: <CAGdLfDcVrW8_ynwBf-pGby5c8q-UHgV-vU7bCOtyWiqdjx3+EA@mail.gmail.com>
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: implement software boost support
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Zhongqiu,

> Did you use git send-email or b4 send to send this patch?

Thanks for catching the wrapped FLAGS line. I sent v1 directly through
the Gmail API. For v2 I used git send-email to prepare the message and
the Gmail API to deliver it. The code is unchanged.

I sent v2 to myself first and ran git am on the raw email from my inbox
in a test tree with the original patch context. It applied cleanly, and
the FLAGS line was intact. I've sent v2 to the list and copied you.

v2 Message-ID:
<CAGdLfDfUTJSAgto=vyRONaF-pUxa_axi5ymo5SL8yxSSTiRRfw@mail.gmail.com>

Thanks,
Poil Zero

On Wed, 02 Dec 2026 14:10:32 +0800, Zhongqiu Han
<zhongqiu.han@oss.qualcomm.com> wrote:
> On 12/2/2026 11:51 AM, Poil Zero wrote:
> > rcpufreq_dt advertises boost support but its set_boost() callback returns
> > success without updating the policy limits. As a result, enabling boost
> > can leave boost frequencies outside the policy's usable range.
> >
> > Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
> > updates the frequency limits and QoS request. Start with driver-level
> > boost disabled, as cpufreq-dt does.
>
>
> The checkpatch.pl reports the following error:
>
> ERROR: patch seems to be corrupt (line wrapped?)
> #30: FILE: drivers/cpufreq/rcpufreq_dt.rs:62:
> cpufreq::flags::IS_COOLING_DEV;
>
> total: 1 errors, 0 warnings, 54 lines checked
>
> Did you use git send-email or b4 send to send this patch?
>
>
> >
> > Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
> > ---
> >   drivers/cpufreq/rcpufreq_dt.rs |  8 +++++---
> >   rust/kernel/cpufreq.rs         | 15 ++++++++++++++-
> >   2 files changed, 19 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> > index 2b1f18b..e0e1814 100644
> > --- a/drivers/cpufreq/rcpufreq_dt.rs
> > +++ b/drivers/cpufreq/rcpufreq_dt.rs
> > @@ -60,7 +60,9 @@ impl opp::ConfigOps for CPUFreqDTDriver {}
> >   impl cpufreq::Driver for CPUFreqDTDriver {
> >       const NAME: &'static CStr = c"cpufreq-dt";
> >       const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK |
> > cpufreq::flags::IS_COOLING_DEV;
> > -    const BOOST_ENABLED: bool = true;
> > +    // Keep the initial driver level boost state disabled and let the
> > userspace enable it if
> > +    // required, like the C driver does.
> > +    const BOOST_ENABLED: bool = false;
> >
> >       type PData = Arc<CPUFreqDTDevice>;
> >
> > @@ -190,8 +192,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
> >           policy.generic_get()
> >       }
> >
> > -    fn set_boost(_policy: &mut cpufreq::Policy, _state: i32) -> Result {
> > -        Ok(())
> > +    fn set_boost(policy: &mut cpufreq::Policy, state: i32) -> Result {
> > +        policy.set_boost_sw(state)
> >       }
> >
> >       fn register_em(policy: &mut cpufreq::Policy) {
> > diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
> > index f316711..ad01387 100644
> > --- a/rust/kernel/cpufreq.rs
> > +++ b/rust/kernel/cpufreq.rs
> > @@ -544,6 +544,16 @@ impl Policy {
> >           Ok(unsafe { bindings::cpufreq_generic_get(u32::from(self.cpu())) })
> >       }
> >
> > +    /// Provides a wrapper to the generic software boost routine.
> > +    ///
> > +    /// This recomputes the policy's `cpuinfo` limits from its
> > frequency table, taking the
> > +    /// current driver and per-policy boost state into account.
> > +    #[inline]
> > +    pub fn set_boost_sw(&mut self, state: i32) -> Result {
> > +        // SAFETY: By the type invariant, the pointer stored in
> > `self` is valid.
> > +        to_result(unsafe {
> > bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
> > +    }
> > +
> >       /// Provides a wrapper to the register with energy model using
> > the OPP core.
> >       #[cfg(CONFIG_PM_OPP)]
> >       #[inline]
> > @@ -741,7 +751,10 @@ pub trait Driver {
> >       /// Driver's flags.
> >       const FLAGS: u16;
> >
> > -    /// Boost support.
> > +    /// Initial state of the driver level boost support.
> > +    ///
> > +    /// This maps to `cpufreq_driver.boost_enabled`. Boost support
> > itself is advertised to the
> > +    /// core by implementing [`Driver::set_boost`].
> >       const BOOST_ENABLED: bool;
> >
> >       /// Policy specific data.
>
>
> --
> Thx and BRs,
> Zhongqiu Han
