Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183481;
	b=vpY1OF3n7TI+feZAV7vjFyG1Vz2IlXQExd7coo2TaRM88SQO4XT6seJ30D+uu6jltWod
	 e/zm22xLnIc/djybVC3NVs9tRnSVzm3uDIYrYISVQDt/sXiFNeHpwgXgxn9Oe5Qh8M24Y
	 /Egv2sPLCsn5qUyoRGgIKm/heBQloGktpqWHvheQriyjrOqrG7bWuE/SszeC1opyAxT/z
	 psoy+msUsca4SeXWL4VSBE5mOq4UrRzGJRL39q2dNexmandV31CqMmLXZ5iZCusE6OKNu
	 tL0+fcO5rL+z3wUhdqKnFLpQLumklSPfyjD4l4Uc7ZfUMK0lo0sR4UGAqJyPxeUMzOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3ydqCGe2CagVTpJmWaaKFNhTrSTjBTc1kfTPQGF/DPo=;
	b=Zs59K21ZuAJTwO/dR8EzTAWkHzKlhdvTtLmvZA1IMMtgCdWBo48sVtzr/Wk9O6otZLeD
	 4s98JytHMbyo8G2dVMQbRgQ9NOjFbjoNQWT5+mL0C69Hy33TSs11cEMOlvCvmPIT8ZD2n
	 2CDjKEQRv8Y6ItMB3mPNv1lQWn0tFad3Qe325o8HP9g6ECvbkULOJaWtuENPAE97Po1I6
	 go4yVQpq/rcl56GMbsgpW9vZpVowv6f8kMkMXsLzPMlYN2VkRnqgWKunBG1DM4yTKz/3G
	 p+uh2dleYyraSzqRb4VgGh4bcGN9vWa+MjX4wkzyprQy1HvNd81rFbT0vIdY2anJIYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBhhHvlw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C92E606A32A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 03:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C92E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBhhHvlw
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so7957112f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 19:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183480; cv=none;
        d=google.com; s=arc-20260327;
        b=PieDNWxb5d3PfbMwEArvaxpMqtOp1A5iVTF9kT27WzWDa/BVCAoPoJP03ix2YMeBQA
         f79XA3BMFZZMDOtKP8Ac5en11KhV9EvrQGN/UhMYdtxP2wcJycB6sQzVQ/VO71wNz5mG
         o7rriamqvrIo2j+PEhvEixSEEKmcafjxMyA0k5oIm1S6o0NbVKeoYiQcEI18V4t8Meos
         25DEL3cUOV5ti7mcLqIYujpqChG9AEZjQfB1U98qQ9e5F3eIrPuzazpXM6cFoGJsV8oD
         a+U0VhC7CdAxt2VXwH61lPnRrZwKaPQSAOPq/QBlOMW03lSMah/44AopOgNg6gUKntN6
         U75g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=3ydqCGe2CagVTpJmWaaKFNhTrSTjBTc1kfTPQGF/DPo=;
        fh=5MMBuYK4K7wwpsHucTPd5TMvWY7drIhCzY+IOH6nAes=;
        b=M1hAktMaMeaYCwZzqXgF1mnwJP44bQuygZFqA/ATw9TrduvV6UQt2wCaDKnlhd1F8C
         W+DYHjvhsj5Zoo5+8AgyqqIn9jvqPclHJIdYh6FmQ7zRuwclyGHjfJYlWQIcv8OTS4xP
         xxif0u92tZ85own1yiEoGpzS6c0iahHNyMOHbVGJEcENoRCR5RdvMysYeoAuXSnZNSL0
         04l/ghDoMJ1mynHSN2cRMzfmNvKbljiaCq6iOGKa0rppoe6yncGa0D7ypi1b1s22kR/j
         1GYwrTZZbrmleB9q18yMOg8FUE7ZBsJAVob5J7dQ9G2afd47k20yfCY9CSDE6G6RPkEN
         QBrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183480; x=1796788280; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ydqCGe2CagVTpJmWaaKFNhTrSTjBTc1kfTPQGF/DPo=;
        b=CBhhHvlwknjIuuFDz3hWSsuxUyz8yXWJqFOLCg0zNYKo0QdR8zTJoc9e6KFxNsm4jD
         pH/2hUfryl3xZVLhtsjMBEhcc8xUk/gd/rp/4Jsh7SgUD9GyKmYTZ+zbNWK5y54MJxW5
         RIMm4ZWR6lMklx75bC5739PgeMlBgi24l03bjDwMpoZa8NdCfsKzhhxKb4FWuTDtrDTN
         vzM2ltTdme1I1xuz+kBRbyf+WYSdu9Gq2OAzx+JSHseEyUu0CMapv2He4haZ3smrGgw6
         j+/faA3Lra0tZ9Cz0tr5KzMSDy0sFCp0AzSsDpSfDlYjluQNtMwCWVr1OMnus4A1pzkb
         KjLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183480; x=1796788280;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3ydqCGe2CagVTpJmWaaKFNhTrSTjBTc1kfTPQGF/DPo=;
        b=tX9sImYrznv2pY/d/S+kIcSZ0GOGvaX9PLnosbt0DlgLTszDHxSp8pe+pJaSKUXhdm
         Vo5Px+Pei9Y1wbfFFyn94RbbMZkAX2YT0Ae1Gm5mQMvIge/vI6ffT2lNZOwnH+ONzty2
         wGDy0A0TdNdqyMwBO95oj6CuJFKUgSQllYx7NmQ6/2xOWosdY/d+uefqzHQ6SpIvmH0U
         Glr1k/h6SBaKG8gHtYSQKPfDecExNTySh7v4+gNmpPw15iMcikGrXvrliCuRRSPB1ZPa
         XA3nPlc5dnyFa+hUU1IRD4vay8BDX17aiNIXRzvHD+7uBM1L3MfxysOcwtgJbof6GVmY
         77ew==
X-Gm-Message-State: APuU4Z+ufs7Tl9VmZStJJyG0s15c1YJoTFjAfpiKFZyII+cd0cLYTjZq
	jszL/To4A4yLvvefket2HnOiSrOc5EsKJCghyszLNzIxiMPDuXjYVw32S6oZbAWDRILfMnMtAHU
	GLa0OH7C9RoMJ4mvaqAqf6GL1BBWebag=
X-Gm-Gg: AZFdTZewV1Q39qYCq8HgUD6RxudM2sovo50k6uL/M1/P4sLQMp0Tp2BzAyvyPIeFVI8
	/j4MX2rAsrm25ns5m4MDrlM5tqiRf2iFvRhCJCNyiYiVlIHfEc7QBPLfeGcpbJOyM1a45eVc5g7
	NAQ2drr3CQ1pEjKGowTghkJ+UfCUnOPu7TWhPe4ANCAQEzBm6uV3km3AMwKBKoxZjIJdPk+1Azc
	Ez0tq9E60vI134YjNYK9w2NUrHvee99uUa5hEtVog+JW/N5ittNeEy+HOC3e2KHWtroHwDfdJtp
	iBiwuwT9j3TsS0lc3qjATKtideFPa5hSKf5uWMEAoV+dcl207f0Y+Rg3StS/4pr8WsXVKiuJ1Np
	soSEBdazFxOuj7teLiTiSUq5ywA2PrN0llxDir+SkV5OQZHGbD3v1B94qo3PoTRsCrh26mLP5e/
	2bn6mhrbVY0MjhcFJH
X-Received: by 2002:a05:6000:2997:10b0:4a4:d03b:ef34 with SMTP id
 ffacd0b85a97d-4abb0e46a3bmr60217794f8f.17.1796183479523; Tue, 01 Dec 2026
 19:51:19 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 22:51:19 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 03:40:55 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 1 Dec 2026 22:15:02 -0500
From: Poil Zero <poilandgginchi@gmail.com>
Date: Tue, 1 Dec 2026 22:51:19 -0500
X-Gm-Features: Aa3M54pdN-eupNS4It8n5iKA7iHpfXzVchVyZDT3ZjYi2HKqDKY9XLcYygQwSo4
Message-ID: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
Subject: [PATCH] cpufreq: rcpufreq_dt: implement software boost support
To: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

rcpufreq_dt advertises boost support but its set_boost() callback returns
success without updating the policy limits. As a result, enabling boost
can leave boost frequencies outside the policy's usable range.

Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
updates the frequency limits and QoS request. Start with driver-level
boost disabled, as cpufreq-dt does.

Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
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
