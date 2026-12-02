Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197120;
	b=idGECGFtdmmibHWJy6+QTIk6lg3jkwmXgQZdnBMDceDqwueokrBz+tAj5gtIfKXirDJE
	 J+yvZxmoNNOEekNy9ymzYWBPuV8ilEi4DzmL0pxndShIurblY/lsP4gMotnzwNi9e2jtj
	 NI5NoVCF0nU3CuVcdrLcYxD5lXyz+mOnR75mNyHhSz1nEJcdDyOkKIdudZM6Do5zeQoeu
	 27LTZahvv5+32V8xjTwBuTPDwmY2sN7Mc6Cfx83d3uGGLj+/T+j5iLZhYH3Bn1ZUaMwNx
	 ylME8MsxoAzN7qM42ejsocegfwWIJusOwImMTaf/MbuI93KN3PpkSpUlMRB5BOHrNdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=laIzAUNPqI5yHSaHg8B6X/0IzYDEywU10X+jCTZ1r6E=;
	b=Cgw7q7arbZNJFU30sUqJrTVVEQspbLB+4z/oHdGPafD5FviEAaf3PLbeM+SHqE9cHZC0
	 8sTI1FRRVfXyK2NG1+TSxzE8lAuanuQrJvlYeIlJ2p0ukepEYXTnUBljC5XiPMcQvjoYY
	 Y7GdxSnlDIu0B7R6WqQUxOt/ArWaeZIqm5f/J3gQ+6DZlZrcmQpZjs1T+IsZcVeV39rWx
	 1HIsTwDNqR6jyZA9gDMpcLeMJY066guevkB6E3RQLby/1uWomN2fwNFduNyLMhLBhiGe3
	 USoVr6qzu/qNFS5Dtdc15XJngtkc4u7+AVunDGuTKkmKOk3idigJjaLHXODzDUBdm9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQWS1SRa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760C2606A323
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760C2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQWS1SRa
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso116268285e9.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:38:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197119; cv=none;
        d=google.com; s=arc-20260327;
        b=G83P531221cs39aQ0yPCRXL91GNlhnHUqp95v2zndIKPpd4ZZfPg8StjSX8qRHJ717
         Xs9c/yvr+O7TyaefM6ZS9p7ilRN5lXW5tNvmIHlm7z4xP+yfAUwJqOYAXXjgmx48ichS
         v+gg4eAOPiyo3wRpRI9olf6NCneyznxcScYTz2KjnVIN1GV9Xx+gbLgPZrUmYuQ1wzJp
         XNwv+zmiblDGseK/YJJ/6NtT9e2q12tWUHEOHCO4IdAzDj3Co0u0sANS6GCoRCVf+c/t
         Fy5ZOoIBTMJ5Xfeu3HK4rrFTC1zBWO7jpC0YmxcBpms7I4NlFaDp7AYUsH88nvMHyZce
         GT9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=laIzAUNPqI5yHSaHg8B6X/0IzYDEywU10X+jCTZ1r6E=;
        fh=OWOl5W39iZMIsh8gTyAyUlfHnwirAzINBCMiYtGLP+I=;
        b=Ho6AcXhSXewQZJhmY4TLJcAOqX28WP8KK/MB1o4Uwm+LtrSkof2stF5EN0P/v2TWYl
         6AtFf6hcd8EMR786jbWvcRY7ayisR/yumnPrFEVex/3qD12kilksZ21ILUjBAnV/+isn
         25aUjkpnudCWoK/YgJHEzPHrWwgVZdZkEG3B23GeTODKaMlomFaoufpobP1ZEbbPD1Gy
         NIjDFxKulllr189ckX9xH7URQYljHtdg2ipzWOwa9I6jzARgN01dWDcTuSjvedQkr3B2
         HlFiX5XiRUc9rFtOeYY2Cw4Ai29WExdvMOxX9D+YbH4RuXSK8oePxv9n1kkhjKwDhg5h
         1tOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197119; x=1796801919; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laIzAUNPqI5yHSaHg8B6X/0IzYDEywU10X+jCTZ1r6E=;
        b=uQWS1SRatjpI2Ei4oD3sVxRtHtxREDrYzAZBhdkU2Bha2iTTl+4G8KX8BSlhU8CvT/
         KRk7EPSScoruUKmLIN38r//CvuEAkEHh97MKqqpKzL5foXKoSzx1p8jKKYJqFwY5elc7
         8ecAOXHlyrnPJBzheoCAXuxHETluVFl3+5+KrmgtzaLzojqQAN3FAVOFsU4KRsg7RbEr
         MmzpMNbc2iywuPmQE749l7KhFgz5o7cdm6GhaPV8CWlScNjFlwHwhRa3JLBN8ilnIY2W
         hgATaoKf4q4xiZfRHFJ/8iLzkxxUdDx/eHoHzyhiBHMdL9uxY/1D4FV3RxiBURUXYnH3
         ZT3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197119; x=1796801919;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=laIzAUNPqI5yHSaHg8B6X/0IzYDEywU10X+jCTZ1r6E=;
        b=VzFjZYZYF6XVcmlwMt8F0ZcNqtROipC8tUc2xI1O9Z7lutoWAjRyNBQj4SjOlpO5Oi
         C94HNvQAp0fYG2iPEJp6N+GSOgDW3yNEdDNdQO1Q7tYHq6NNUglPSOvPjRu7J0v//ck1
         ZQzTw+d6SoHK5qcIh9Z+u5Z1xS0+iCH6zuYbwWyIO7fiRQo5Y9OW3Dh0boQ4xLzPId5U
         v0blbZHjJ3j6pDS/btyHVtC/EFwaV9+QM0gitLc8kmPqYWLPEjnpWGl0HMrFn7d7yIUf
         jNEor8V8OCQux99w1ZhSi979caDxJpHzYqm9Nl1XdPa5pNskV5VbV+EdI3IV8BVSIbca
         fajQ==
X-Forwarded-Encrypted: i=1; AL+hErFHB1QKGDAGUD1BKTe7D2ykWoVYkZFnW6uOlK201wN8oPIC8bNTQbUJGCGTudvIj7qx+UkNpYV4Hw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9lzbm/mdIYlZRjFJ8VIY/5yjq7GHKMhlZg7mcujdc1NnMGas1A
	YchB6bFmfHRjIqk4WGw+P2ChJsRme5Q9snTq91N3kvk1Z7iTyTBv9JPB5xYzkMCOXQe911lwFQM
	xH2BpLwcZZn4oYeeM9sZ3PX/PIujqZ38=
X-Gm-Gg: AZFdTZfpQLQQMoQrO6S976GOvPLIrvc2RZEonWjFfTkIgxXgEtgmV4gc71nkrWZJ8fw
	iLnWyNYiua9Sfn+JUc/7t7JEgDt3Rx98pR4EPZMGXgpvLpPSRwuVYW4pJr6X5zZ6pEfb45dczzm
	EfEK7QMwAeAJ34xs1XQduZ2sxAu5hAqwzn7HYx4fwi4AO1C5Zhde/WDA+EcWt8gmBnwnKvf6HH2
	2SbqbKQ+8JyyA3ztNQyZNa6LHO5MQD7+KTgwT7hQX0d4suvNnigP/+hriCVH8iF3kUr3rzlj00r
	Sg1qQIZ9X525ltK6j0qQsafB3bIR+QRXj0Xg5DbWhjGGDlTWIFZKktzrqan5yTdPvBbGKIdLnd1
	vEWfeNXHPBHvLbVAO6Aa95k7X3JKPgSrIkxBlnPzuPFIK8ru3NlQ28yX0PJXq7fCculnY88pl
X-Received: by 2002:a05:600c:4e0b:b0:49e:65f2:db64 with SMTP id
 5b1f17b1804b1-4bb887fb66cmr843317115e9.5.1796197118708; Tue, 01 Dec 2026
 23:38:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 02:38:35 -0500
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
Date: Wed, 2 Dec 2026 02:38:35 -0500
X-Gm-Features: Aa3M54qmHWk4Oayg34-ghHLIE8frSoLuHn946TQc8zC_wiUlKRu_zLsz62fkSmA
Message-ID: <CAGdLfDcn8zV1yPWmTFHAYjF1Uce+SKsNeXdfCbELEaHhNhDX0w@mail.gmail.com>
Subject: [PATCH v2] cpufreq: rcpufreq_dt: implement software boost support
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

rcpufreq_dt advertises boost support but its set_boost() callback returns
success without updating the policy limits. As a result, enabling boost
can leave boost frequencies outside the policy's usable range.

Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
updates the frequency limits and QoS request. Start with driver-level
boost disabled, as cpufreq-dt does.

Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v2:
- Resend to fix line wrapping in v1. No code changes.

 drivers/cpufreq/rcpufreq_dt.rs |  8 +++++---
 rust/kernel/cpufreq.rs         | 15 ++++++++++++++-
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b..e0e1814 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -60,7 +60,9 @@ impl opp::ConfigOps for CPUFreqDTDriver {}
 impl cpufreq::Driver for CPUFreqDTDriver {
     const NAME: &'static CStr = c"cpufreq-dt";
     const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK |
cpufreq::flags::IS_COOLING_DEV;
-    const BOOST_ENABLED: bool = true;
+    // Keep the initial driver level boost state disabled and let the
userspace enable it if
+    // required, like the C driver does.
+    const BOOST_ENABLED: bool = false;

     type PData = Arc<CPUFreqDTDevice>;

@@ -190,8 +192,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
         policy.generic_get()
     }

-    fn set_boost(_policy: &mut cpufreq::Policy, _state: i32) -> Result {
-        Ok(())
+    fn set_boost(policy: &mut cpufreq::Policy, state: i32) -> Result {
+        policy.set_boost_sw(state)
     }

     fn register_em(policy: &mut cpufreq::Policy) {
diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
index f316711..ad01387 100644
--- a/rust/kernel/cpufreq.rs
+++ b/rust/kernel/cpufreq.rs
@@ -544,6 +544,16 @@ impl Policy {
         Ok(unsafe { bindings::cpufreq_generic_get(u32::from(self.cpu())) })
     }

+    /// Provides a wrapper to the generic software boost routine.
+    ///
+    /// This recomputes the policy's `cpuinfo` limits from its
frequency table, taking the
+    /// current driver and per-policy boost state into account.
+    #[inline]
+    pub fn set_boost_sw(&mut self, state: i32) -> Result {
+        // SAFETY: By the type invariant, the pointer stored in
`self` is valid.
+        to_result(unsafe {
bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
+    }
+
     /// Provides a wrapper to the register with energy model using
the OPP core.
     #[cfg(CONFIG_PM_OPP)]
     #[inline]
@@ -741,7 +751,10 @@ pub trait Driver {
     /// Driver's flags.
     const FLAGS: u16;

-    /// Boost support.
+    /// Initial state of the driver level boost support.
+    ///
+    /// This maps to `cpufreq_driver.boost_enabled`. Boost support
itself is advertised to the
+    /// core by implementing [`Driver::set_boost`].
     const BOOST_ENABLED: bool;

     /// Policy specific data.
-- 
2.43.0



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
