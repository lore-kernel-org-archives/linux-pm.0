Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268244;
	b=rj0oH26EvPZFa18Cwf3mwkf1BE4DzUR5lIe8P9pnDfXvdhOKnqpLDgqCeHMyXaEyVjFf
	 ZiwoXPzu05QawlItYWBguyXpIuZ7ixQqFYA79e35m1Ql1mhkbNEAXMQn6o5OXI++ZR2Mv
	 p0whW0kdrGYqVUUqwP4uOPm0q6WNDxlX/MjHkRp5mj4/Vnl+XAATpp6Le7DWKRrhi1t4y
	 YwV8Gz4DJXEDVUhmU/eAYf/AOGS5tVFvzlILkiI883kb7OjLsxWGwAgc7ZQRvKDw+SbOZ
	 sPbtejBRbAeO0kTrg1KJTAQqmig1k+Zyh0Ftxd0LHnNSb1UNjC6cEWGW4dzxjoxTy8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9Uvz/MKerxiDKuvBadCqIYTXPHQACUCD5yfBh0U4FbE=;
	b=dBUW+hivHaGzNd/CFUVcmJxvjJZ2jd4OmKxHYlfFWhUROcfuB3YKhBCZ7Heeu49YyTjQ
	 zh3P9vuqjW9DBT/Vh/5WWt99x1p273iECY1qGrpJi7wrD1QvoIixqJUJnunwhDV2fLkSv
	 henG8QUecEZrkkCzRmjM3+xxYacmwCS2j7q/orFZTwoHJ9solfmQ1o/hWYHUipBSzITya
	 4PXWaRr4vhtMkdJ7gLBJBtu7M7legGmaZQsUM4dbbbKENth/y0Tt7fcRLPMtzhLolPmR1
	 MhNPvjtFiVs0btGMM+KnfAkOUiHefUasL7unbFRSp3UKsSJJipiqq+k4bOCcxq3t4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BujF0uo4;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0973A606A32D
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 03:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0973A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BujF0uo4
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so6057109a12.0
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 19:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796268243; x=1796873043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Uvz/MKerxiDKuvBadCqIYTXPHQACUCD5yfBh0U4FbE=;
        b=BujF0uo4hjG/vlyH6l+PNatlufwORdXKj3ZAg9HX+seRd3vGg7rMAYFrmPyfoJItp4
         qIpCGt68Mx/IpqPQNKhuV1l6ZQpsi1WQqp1Cmp6029jif8EWNX3i5wm5HD2sgl1ntrQ7
         jePEC/IjjZoTemCIWP3N/a67jARbDtSeTF+EDWbaI9lKYwu23RBCQH7TuQqev6xPguZI
         LzOzFQ8B9kBVWHWWvwb5KmAq87GZSoUEdpIQ7dHqAp7F9vyK5QSVzpm+LuOqimrEwpD5
         kgVoTLLNH+RuhNih8A8/1eND56F9cwzYhPoJye3p+bNADY99jFOUb2/dldYKV7lHQrP2
         L1UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268243; x=1796873043;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Uvz/MKerxiDKuvBadCqIYTXPHQACUCD5yfBh0U4FbE=;
        b=Y7DikxXWLCwStDHeKqSPRaMGXLHgVcZE7EHd48wUhxHyjizio5x82iw7Fb8TPxVMqB
         jyGOMCVxju3Ccq0RNjEm3zs4eWBAiaA+G1zO/ECzUUzNsq+MapHrv+OcDYzkQHnGUygd
         JUAdMs74JI7X0Waxk+ThszwFRItahbchye62LSqw2hvSV0IpeXC+LLvCtkewbY+q6VrV
         o/Hi0p72gsQ7SaCF/HIt/RMA4AZ/r3yQwv5yG5ijQp/LpAO94KCKr8jOn5S366lOQwZm
         wNnace7VcccPQ1PVDPK7zQqJw4s5d+OzE6G865Bpf3qnuz24jv6YrsWCQoyQdQaLOw3H
         HbEg==
X-Gm-Message-State: APuU4Z+s4AGt8gPm0yVSZxxndNLUoMZYOerkqAbduOP1E0HivnFzRXWW
	DojgZMRacsENzyL6k9w4rQFHO9jzBXDF4CWIScBIbgzJwBS39S1nqspGl3CA0OMctOTiGw==
X-Gm-Gg: AZFdTZe3wRzfd2sL4Znt3kT/n0DP/EmtUyTrbpdKx0qLZtfdYWVRUSxlXAxYAAFDBGh
	akw1LxfN//go+oidaTGTGt1rYh8Ss7TxaQPiEfeKOnPFk65+nFI3cHF/9b4jEZZrYEHHZXhJ9Da
	ymmlK6oytBlMOLfbBuSoxFlFMVT7GKbYtNY35+GTZm0RabmBJkXhhtTUr26UT1SqaqL9FMv7pQL
	V2ORTJMoE/N2z87zTEcZbikyCtbci0FkwZpt2JBNmqE3KNMZqWBFK0MzZbiCMtxrOh4hXo8vXA4
	4yXtWarKX6wqIgxAHV3T+KOv7vOWBFkZFyRa5Bts8fyZ7wb0poTgAbCBxQYl3JibXHwuzgRuNZU
	fV0FVnKlj1/rS2efH5cbRPomHoLFsJ86VxJ7xO6wFnvLBRk+G75DB25H93f4psERW3rNYYko8+b
	2fNrdanNV6NRkXjqS2mIys85DSeAurHWnCq385J2o1aQBhX2BLsjuPfQf0BIC6sM9MgOh6DBpYi
	18fFJFHSUxjQOScO6lNwS4qpHlH91OE/bxSFOedtLDpCvGgQ/vY9xI0iJnLHITwsDvK58SHqQ+t
	SgeYOmTq8/3itKbml0BxyLpGMTsnIwf/SN3ziSuiPKsjmxLyCkIqXbZsRNen6jfye6/Szyc/KmS
	a73vCSIXVhKz+nYLGjW/KjCi6aAlgZRlifJt2NMUpIjRgeA==
X-Received: by 2002:a17:90b:4f8f:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b4f2607685mr26593821a91.64.1796268243159;
        Wed, 02 Dec 2026 19:24:03 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65000sm1935290a91.11.2026.12.02.19.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:24:02 -0800 (PST)
From: Poil Zero <poilandgginchi@gmail.com>
To: Viresh Kumar <viresh.kumar@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Subject: [PATCH v3] cpufreq: rcpufreq_dt: implement software boost support
Date: Thu,  3 Dec 2026 11:23:51 +0800
Message-ID: <20261203032351.1043233-1-poilandgginchi@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

rcpufreq_dt advertises boost support but its set_boost() callback returns
success without updating the policy limits. As a result, enabling boost
can leave boost frequencies outside the policy's usable range.

Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
updates the frequency limits and QoS request. Start with driver-level
boost disabled, as cpufreq-dt does.

Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Changes in v3:
- Resend with git send-email. The patch is unchanged from v2.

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
     const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK | cpufreq::flags::IS_COOLING_DEV;
-    const BOOST_ENABLED: bool = true;
+    // Keep the initial driver level boost state disabled and let the userspace enable it if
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
+    /// This recomputes the policy's `cpuinfo` limits from its frequency table, taking the
+    /// current driver and per-policy boost state into account.
+    #[inline]
+    pub fn set_boost_sw(&mut self, state: i32) -> Result {
+        // SAFETY: By the type invariant, the pointer stored in `self` is valid.
+        to_result(unsafe { bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
+    }
+
     /// Provides a wrapper to the register with energy model using the OPP core.
     #[cfg(CONFIG_PM_OPP)]
     #[inline]
@@ -741,7 +751,10 @@ pub trait Driver {
     /// Driver's flags.
     const FLAGS: u16;
 
-    /// Boost support.
+    /// Initial state of the driver level boost support.
+    ///
+    /// This maps to `cpufreq_driver.boost_enabled`. Boost support itself is advertised to the
+    /// core by implementing [`Driver::set_boost`].
     const BOOST_ENABLED: bool;
 
     /// Policy specific data.
-- 
2.43.0

