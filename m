Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197233;
	b=Hey51plWTCDTiffBP+fluFT1TM21LVBJOlVyt3J6yFQlG4wPWRxV7jo2GiVYY8oPKqzR
	 avv4rw0L3J0X8GlRPt63VoDwgYFYPLW8DkptDU+5HWBL7k5DhV9VXn6LTPl0JD/sQpPfD
	 HUojSM2JqNOh9JegLTmdKmEEDnMRC42kd8DWQm7eDgae4ugJRebYczVjnKtOBeM7JWrmA
	 JOi0q1QtsTsfMzQZ0iHnelhOEjChTtoFC4Q8TzXmNB6P07XcXEjFOkpajiEjwNiWDmfLQ
	 LJeNzkxR/b7fkyzFJ5yNCDKgwcbdX7pCXOUTREOv9IWHQHTfKNcDrxdHuR2Gtadk/ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
	b=imoKjATFNln4D1kMNY290W/jX2vxxsG/+5cxOYxndx/5ERUTjOmGfX+gf1X0sgWzGor1
	 eUaGWahEiifL8n8DmFsSHbKmXcW70K/saGCDm3j1ENnKsDKiLNSo5XyzYZPhIMbMwazSb
	 Eu0KfDfHphHfEJJneQbf2G9qIMWOzKDjwLwcel8C0iASp5vHo+Bw988M3nTrW8E//xLlK
	 bx3PL06uk1sKpTcZH5jRatzvqv1lwaFsb2ZbDpz0QsbWrreZ1t9KJLMQ78HMuJEUMhbpT
	 L+rWkuSKci7mfXshNpcDCzMhi8dkyyTc5oqGmycW5LCx9mAduYlg0WMMx2dEvJUydpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgBFvKNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9FE606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgBFvKNt
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12118000f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:40:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197231; cv=none;
        d=google.com; s=arc-20260327;
        b=NQiw3KN+vicgMEwiacV3bTTYueFzqQ0z9ccq6pgFSYABycHbHTTr7DXsQGbZccLYOQ
         gvHYauN35gqNK4FR5zViz1PAHdeFSsbwY9vn4HqJFiPfRmJIIZupbrgT71PVp+670Bwr
         +tHzFYFFsIZb40utmdBQ3a40fq9FMDEwMgLljx1oG0kqZ3SL4M4eGRcX0bMRLZEAnxtX
         R8ZjpSbXZTL3q6szNhkSMbBEStgv9IuSQDyIAlw8svmyGnfKMmGNnT1iQVFZOZA9UTGd
         aZSff8n0rqvs4bQLsN9XmA8bSSELxKgZIL6MRbgcYinjMvxg8OP25W2pNWjG8fz8BhCy
         JFgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        fh=+zOfBfeVBThZJBRI3lhCwMVq/6HeylJNAxjbMi5rh4I=;
        b=StrPuzHCnnEXNZ+Hkn/C1ai0eyXfSIreRvFyl4qI6Sg5drO8+WMGQ4sNYa4h26BxSk
         LVxFvUNren5xMthhJ2MxwFxh9Nrt6CUW9yV2nDltpIJQ9QFBZRvOJmoLaLNL0iAmwBbF
         JuGxB5+OYi1BwzxJtwWI9S5KPvkAO+WIJK7gVa+TJxRDZKEQB4vd+Ae/YGFatTgGT01t
         V0bmsSQUB9eaHtYPH75WMEjIFhaaQTEXGrCASM9WW/PQlpuSphGMrK6pNb+cav8itk+N
         zCtJoNWicwgFhBECk77GVmkDdhTEUQYLq1N0NNpKOy0cwZvUeOaanZxTZaG9bOGPO+uf
         5yfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197231; x=1796802031; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        b=zgBFvKNte1G8N4k+qdZ8Qm+7ajqrTU6o7ZYcI7fuAJt90pZ0WD6gNS9BcgffCl6/s4
         ieQLYK4DpD9plKsPUwsIpNXrmvtCG0ZQw7WFuXizHE8FwjGXMSTo/erj4DsaecduLM2R
         woUPDdw+dlS6m5MZ9gaUrqKSgl2SblxpliyMHYRhvkcUX8o+bMDxCVNvf95WXJ0w/eCk
         9TKi/WHP6YkPwa3zdlMEyMF2GRgraeRbtbY06B7h/D17TwgSGdNMlrDLVog02WxE/GzY
         cpD6wIAOIWav0j0elnC0HA66oAkfhKtOBy/59ky0kP+W9Pd/6zXC5dn8DwrhXMVT9O8E
         eqCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197231; x=1796802031;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        b=cbDvXOiU+IsirH3P4tuTKJU3qfcVp1x5o1UtW+OzlyRHSW2XfpaQUkqKn1DAmlv//t
         V0ahqOROQAdZUIGsdnl7c16wsCKHFqrg/SrwIyFCdjB8CcIKHoDupFvkwOU+NaPbqwEi
         IWPVuTEOGitBYdGGCx4C31ATwf4JTeMFGCwoZuLAOVZCIjMFy5WjRsHalcrruyPBt+k/
         PObVI+3Ll0z7PibA/hZOvimjZKMWfGdrgyE48eIj66j3TerhjRwcyWV1jNWGx5nb33iw
         J+W8aRGsZx2ZRu8XRuXW7GDAx7ocKgdJ96QfoEbjhdTXfS57cWRmfvbtd0Arn/5CW8Y5
         PqRg==
X-Forwarded-Encrypted: i=1; AL+hErHJmeIh6Tn2BQsXSvTK8w/iC4+O8bnIgm89e5p1wmsLmcTsN2++V+DVb7Tve6MX33IgbDZABOKsvA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KKO9QFKVWpE0gg7LWq6dJb5DD4GsOdYB6Ym4T3II9eDV8cClj
	0Par8RKB7ewzOTMzAZ5YMZ/Uqi1ZFYHDWFfUcHXYqb+FtPLpSBw+sfcL24IO1v0uoKZdFS5NhoH
	bIlD6WHFBp6NptTt20zgztLBYYqb+fz6AABaW2L8=
X-Gm-Gg: AZFdTZcjeZnM+6KlLhwAcPh87192El5EBFn7PvPEyibp6goBrcXgOaG2da2qroHYajU
	kJCXJjfgb9e4kEv0gW++vlMKL+Nz6nrGwnwMRfG7tXTDe29o9zrI76EOPD8ZmCmXhAtYGZ1YzEa
	QpfSyY+tBXTwj4p+SYTsk++NgM/WU28YHQyeHzukZIJcys9181NgehAlRlL91AQucth2qaJHpn2
	/z4qlNcvjBaYwfm6qNQ3b6aiwJOa6xOlFcxRfqRZlMaHPsvlv0tez6gT313HrFBrrgzecVFreQV
	sm9KxnXZnC1/dlkEh/+U6uUgxLlt2s6/c1HciGay8UZ5Au5gCM4Uwixf3pvheuQB4kjYlkhaJOS
	uKpDz0wD/BO89Tko86g/jBle7IRpn/Fky7jaPkqK8DOFT41D2XdzjLtAJ61pRqJ6ro1cxKQT7
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id
 ffacd0b85a97d-4abb3678d71mr71525120f8f.33.1796197230872; Tue, 01 Dec 2026
 23:40:30 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 02:40:29 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 07:40:01 +0000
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
 Wed, 2 Dec 2026 07:39:45 +0000
From: Poil Zero <poilandgginchi@gmail.com>
In-Reply-To: <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
References: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
 <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 02:40:29 -0500
X-Gm-Features: Aa3M54rtzsMcUMKSyrS2iDlVDiYTl1EN-jv4xvGE6HMsS7sagVx26fG5kQLeswA
Message-ID: <CAGdLfDdDGBMmdO_6oObHms7iJ5dcQ0RhDGmN04y_0y_9AkD_rQ@mail.gmail.com>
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
