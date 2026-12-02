Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796196558;
	b=1s6C/IpKM549GKZYGr6B8JGneO3WLbaFVs5zK0GUh9mLTt7zzN+kyIhZMpiT0YUWFMPq
	 nxs9T2lwi/nNPX9sxrjdCQFPkv40C29pyRsgJML6CFq+DXqk4QYJ8YbCRvL5EBp3/dkm8
	 IB6YZPHR1xRnLG8RzE0mhJVl2l4iUZDc6CT7l4wVWfE3zlh+3b+vVuSv1LCE4+39gcYLC
	 aMkRrbxcNh7bEwNm1VHQPIc5PL9NfMOAenL74OxHUhmcunsv7aR/JaoU7hFgzA9iD/Hx6
	 qukYxu/kPx6x0uLHKf4aG6sf8bT0qYe5BQVW5IXOnFkWXzZTG4uokYXVQYZUnL031AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
	b=Sqt8ndTLVgjUu4YBqFaFkuR8gQv5Xs0X3BS9KT4Sa/B/Gz8Vqc139zDlEa1AO6pjXW85
	 KLjaeseoYp8nHOZDVV52Cb80kFMO6RNszYksQmd9kAc2PV+8OdhFdjj22HibGNH5Hh65d
	 EZs2/xTN6udecIVdRVbmSetPtZbd/olGJ73UTUO4/zqJdi8eVodmK2c7pcx9CR7hbvUJ0
	 NWI1RNY+JqHHklrhFMg3nygclS9+5i1fId7vv67ajbxqjfqXWgmNt4ej4Vl3tMXjrhc9Y
	 tMERwsfi+xSOao3ez334if+y+0v7fnz6OUqHoKMwOWYX98Kxt/sAS6MTynrn6mrji6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYzFR14f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD25606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYzFR14f
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7500589f8f.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:29:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796196556; cv=none;
        d=google.com; s=arc-20260327;
        b=h5vJibqmAo79WcENeKo6GvWqQHekUOleE5rIP1uhqwqtVwi9NWv9/ezTkTsJJgOVsK
         G3YQ81xN2cJSvJoYElJqoXtzMBktshE6gFcXdK4N2Lg8K1DAw7tEPf8pBT4PbZluXeaI
         5T47PLhWNizbnWI4MsU3RyQbLP4ST9RecYQ9a3QqI2O5dnXnCeZHXBOMy8wIq/FciC4C
         aFmkg77Xz6G4rTfUjfSJYRR3f26FlScSp0e+kKOsF/Sg9Z6uYm0xUBSLJfSK4tzz4IxJ
         awkIvCmaxOgnYlIiEht+DzjkBV/Pj6dhhBkMThQokK4Ngh6V8jIB/f9BkZvBBM+P5WrO
         HCYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        fh=M1MW9krynXslkvo6XMZQ4iINc9SMoWHoQrQfgN6RvC8=;
        b=IBZ7PSdDu7z0hJwyl3Okcmc4ah6kEJ08fJYiNSqqpgbOK+sqUZZkolF7uiKOVSK7Ta
         NN0vocatOL3KSic92hKdH24eDefQAmPjMGrRmgAV36n+4CZyCa/l07G/NTYPpWhiXdLm
         7E487NSsR7SCdQmqFw9Y+cMN2YMoPsXH3wlJ2x4kcu+e+oAOwsMsP+FB/nArp9HfAgRR
         JKbUJg/WFNvnwxoR/llosuo+JIOAhbE+PMXO95/vGm4CY4+wVCoGkrFyBkIhNcHw9262
         1Z4MmQ+MlTMcYW+TkAlGJ9YZ0yyw0Lc5M5rojEXAmAB5YRX53SACqKpWKNa8qEj+85kO
         EAZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196556; x=1796801356; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        b=eYzFR14fK7Xw4sfIqUwQ5j1/pWihmf9FQSsYncFnUtBAOw7KgDo/GOXfo9LMSBJppf
         sDKCLXWB8YMj/vDPE8F86kWbKsPF1f+whK/HesYuAaJXA2o1pUPnCExBoVROu79wUgMF
         T4Ys/rG0SyeCEwvR2kQ1qYygNyP+3lkZt7QWAKRPLH/zfkuZeOHk5jOPuVgXhV1Ii7RV
         T7Qsd0HdHARfboN+BQSxXdXT7LvjjdgyLli2wrpTBiCbPwReNgWkCaQC7NlXPPqAdte9
         47oGEh5IgYGg6XAhWUdJyNMWweW/SknM8wqPLcUBGVEKRlnxfAodkjrPgrm4EBjmemtq
         5cig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196556; x=1796801356;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6cJdIMjoL32HmOohSdyEn61gbin5vtFUwAHikajbvWE=;
        b=I3GYeBHax4S2kcLp1ou/hVhRLDQxfGK9o2Wp08Ucbgr0EynuveEgrLU3UKp8YKNkhx
         +qr8mVjgcejppVZDn9ucrewvlRj8UE3GWJvnzfCrmPZ+OLXSd6VOtPBAyzvT6XdO8b5o
         iPcdwG202R1kc5gZhgjcgZZYEMtpbVEL5Fyd7LHuxknvDtJ9CkWXMbmEyFegyD7pjAIY
         J0RhFVXsOfpiYpt8IvzU23y8MLU46fmgZpCNt2ITpMCIZyy5c6+xK6Lo3fwnK/vXgyg2
         WuVCsqBIRBCK35LZM9SLD3qbI1VKGZc1zEU9gxpL3f/omYVa3idrZVreMtt2k97KSl3x
         vYhQ==
X-Gm-Message-State: APuU4Z/FzG+zqO7Au9CpkP/lIC1pAnIw7iFRFyUpFF2a17SCr9/s+U2W
	wOpHZaVKdC5NZAVw5IeZHAfkotZePNbJ8Bx5T6nbWQMubHnfg50KF4QGTL4z+HY+LFI8Z7bJV6D
	hg5YH495PfVl0lC57zMQCEbAW04vncAg=
X-Gm-Gg: AZFdTZdCgsmi8V1kk4HSOQpcCx/KgfJRlqp6FoywKquTszB+lUPmJ5fv6CNVhZC0Sym
	X8A5sNci9S/kkXUnBJYoAqSgr0bmwi4A85+wWE9Z5jifZJaBqvYRcd5JU75wwWYBeVgaank5bks
	iyGXLDafM7zwS+CY7KCLQ2N5+9sp4gAGHaJI3w+FbFSMBYBdjN3tPpo/l8gTehCD1qmnK8Xr5uT
	9DWEwM7aBvEw/vgKhvembfYpNNX1kZxlOMk9LLPbNS2141QJCJVAWGNdGiGHUxXnifZJIUGI/Bp
	CJsQF8tu5HH6+lUsGR8Ry1XDXnHlRqABy9WDEktpvS7av9sHYH0QC4QwmUHEMdUY/hMWwtVXHKE
	xAU2bN4uC1K218GBy7kOfhFT1tj3vardbBPlvUnmjdMQA9s5A6cjQmZ+M/6fOYET+XUiffrI=
X-Received: by 2002:a05:6000:61d:b0:4bf:6241:aac2 with SMTP id
 ffacd0b85a97d-4bf6241ad61mr35061923f8f.33.1796196555551; Tue, 01 Dec 2026
 23:29:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 02:29:14 -0500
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
Date: Wed, 2 Dec 2026 02:29:14 -0500
X-Gm-Features: Aa3M54ozDsHnjgm9Hc5T1XciPip-uHonBn3tuw-0b64ypAincLMgeo8J7ntfHQs
Message-ID: <CAGdLfDfUTJSAgto=vyRONaF-pUxa_axi5ymo5SL8yxSSTiRRfw@mail.gmail.com>
Subject: [PATCH v2] cpufreq: rcpufreq_dt: implement software boost support
To: Viresh Kumar <viresh.kumar@linaro.org>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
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
