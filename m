Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797669001;
	b=fL2w40p86uAj5nLKuLX7Z/I54L+T0UFEfBe32ww6g3Vdt8BCGuikIcjn/eJjK45tGiE8
	 EdJxLnxFJrk7gF5rajWfchY22B8LcvBq/gG0T5Vc09uzsjeo/hh1a7wSKcAzT4PiPXxUU
	 b94AoVv7jw8NvAWAFRGsJKGAhQn7vx1ozOZjFUYur3Ykgi/QnHENKsi9WYdq3n/9JG0XC
	 nP+Oa72+ozgLI1qjxqdGynwdEFzmtgtKeHGu3GkNPsTvmaIac/Yp2pxH1sCAOFyhyx/Tb
	 fms/0yCBK3MnOPKY4yP+fTsb87VFm8BZJgrzAGxPscW7Jusb40tLY8B5ZBSnGoUDqTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669001;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6S9X2omZEA3zUqbtaW/Szwwa+ZOzCTiWxtTs5i4XC8A=;
	b=40tCsLvZT3Zp1GTtGlwgUf2jE6XkCTM6YBuWujY7iG4JsXgastJob++DTeR+hTidO1TN
	 bMG0qJNE5xobwSg07p4YBbr9hUGVWBM2I6OD0FYSlvIe1MeFhKKvM2X7BsVz2jDS+I2V9
	 XDneP33ecpi8SPSi8DflQvRfbtcFl3i7hcIWXQPl4thJPMuAW8cDSK70j1KDJxLRZrAIi
	 AmTCgofOpynmvWMoVXaFrzi9JvH817UoXP3gWANixmMqhb65+jdFqoa8aF4XssKktjs4V
	 +7z/KNAX6+vW14w87a/isdUEREYcCURCg29Ly7+Gud5/v7Z0WbDGqMIg/WHnW+E5EOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEJaR9Wl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B872606A32F;
	Sat, 19 Dec 2026 08:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEJaR9Wl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797669000;
	b=uat/XRIw5iR18BXarkmg6opHO9NXjFwQR/g95PnZVY278SBO1GptcUDbHCYSRZB2Bi49
	 8YFHgQWW5uHKEshnmgHjMLZfuax84pQzmk9HhEgwiyLdzTmmObzfVVklhkISu73Y9oBfZ
	 tWpXM8PqBKvnXW9J7c+nJOyAGCXN9QSybXgpo3bdDSdMx4rBZK+yD0i4bmn2EpQHILiqG
	 snmriEj2AiGFdK7pW8d2fMZshJiNhvr4pC9q0sYGrYnMGd9khXnd0yoVK6UXXaVrybfSS
	 j2vXYFTN0theq/iGVcPvnb3RV+aFfVlNVWm6VZDkoSJuroUqWoNVccBeskx3E5KMUhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797669000;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6S9X2omZEA3zUqbtaW/Szwwa+ZOzCTiWxtTs5i4XC8A=;
	b=p9UkGsWo89Mua9Ky2I1SJRdUyriA+iekuntHpb1Ue7Pli481gVK79SUGx0U9bIDGse19
	 9yz3w+D/wfiRi9JgRHp3ulbng1FHjRaxBBI3TjEykFRDHPEZFEhRNveWwpiHA4Awrho62
	 jNpAlQ1bD4XzQsfC3KfsX+6CU5QTaReqjXEHsHUM09TRezsiuEQGA3dIYCHAF5MvMgYYJ
	 dxLSr8ZXTo6/LlBvuvY6TJVC+cS71hyqYj0ErAJdNODQWxgVOH6mx2UQaoyw1zKxUwfLe
	 oelLBPdKDbMUs2SbXJbP8VM1BtV9NQVcsJO6NfDhbd/kwM3ZWEHGUZhL0C/U5Gm5Qbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 664801F000DA;
	Sat, 19 Dec 2026 08:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797669000;
	bh=6S9X2omZEA3zUqbtaW/Szwwa+ZOzCTiWxtTs5i4XC8A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WEJaR9WlxrqLqE2TMIEuGo/1L3xectCUM9Mc1FquE18VCHHj8SSqkTXTzoronmvS3
	 67xliI+/ib0QY4yg61imDWvwDfL/Izc5VX4E3ELd81y0yFmFbwU4aVtOKdjV9hC595
	 Q7aDRPj24xEJ3iA6DAaiaHuOuWXj5zTABjVwprduueF3xYDkYvRKxEMKzRQCMyr4ut
	 r/AYNZK/MRy2IwhdTh5uBvAkqUA5w1O+KUj5zHcTYhzZmhR8ox37aN+VHO2ki3FVyL
	 bo/N4EbuifUrUgye2lWLVV2CtGurzTSOZZFK9Cl7EimZVIjpwmwGQFhGknRW2IJzze
	 na6gVT/0AyOoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1D505576F;
	Sat, 19 Dec 2026 08:29:59 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 09:29:51 +0100
Subject: [PATCH] cpufreq: rcpufreq_dt: Use static property names for supply
 lookup
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com>
X-B4-Tracking: v=1; b=H4sIAH5AJmsC/0XMQQrCMBCF4auUWTtoorboVcRFMk5sRGqcaUQpv
 btJXbj8H49vAmWJrHBsJhB+RY2PoYRZNUC9G66M8VIa7Ma2xpoDJpaAQikH4Sfq6MZIqDml+wf
 bzjtD3XYfaAdFSMIhvhf9dP61Zn9jGitZH94poxc3UF+nmus/vqgwz19iIAI1pgAAAA==
X-Change-ID: 20261219-perf-rcpufreq-static-supply-67ba1c735fc4
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797668999; l=2394;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=+tTMP7hPDp1UwAj31zKvYVK+Rlxfvd8GgAoIPqDjsEU=;
 b=qtzpWxH2JdBU6EN6Kl33NZ0gFjx2VAXXA3aIPZPVua8lKiOYp4xNkVfZfycFgDnJziO1Z0dR8
 aAKGicVYBnNDFADqfBbpjdAWfY9u395HnutHcFKpNPAXDkE+IDjpxI5
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

The driver only looks for "cpu0-supply" and "cpu-supply". Formatting
each property name into a CString requires a temporary allocation
even when the property is absent. CPU0 can try both names during
policy initialization.

Pass C string literals directly to property_present() and copy the
matching supply name into the CString required by the OPP API.
Keep the copy inside each lookup so that a failed "cpu0" allocation
still falls back to "cpu".

This saves one temporary allocation per property checked, up to two
during CPU0 policy initialization. Copying the matching name also
avoids formatting it and scanning it for embedded NUL bytes.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
 drivers/cpufreq/rcpufreq_dt.rs | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 656bc960f5418f..7a0df179cefcd8 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -22,22 +22,22 @@
     sync::Arc,
 };
 
-/// Finds exact supply name from the OF node.
-fn find_supply_name_exact(dev: &Device, name: &str) -> Option<CString> {
-    let prop_name = CString::try_from_fmt(fmt!("{name}-supply")).ok()?;
-    dev.fwnode()?
-        .property_present(&prop_name)
-        .then(|| CString::try_from_fmt(fmt!("{name}")).ok())
-        .flatten()
-}
-
 /// Finds supply name for the CPU from DT.
 fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
+    let node = dev.fwnode()?;
+    let find = |prop: &CStr, name: &CStr| {
+        if node.property_present(prop) {
+            CString::try_from(name).ok()
+        } else {
+            None
+        }
+    };
+
     // Try "cpu0" for older DTs, fallback to "cpu".
     (cpu.as_u32() == 0)
-        .then(|| find_supply_name_exact(dev, "cpu0"))
+        .then(|| find(c"cpu0-supply", c"cpu0"))
         .flatten()
-        .or_else(|| find_supply_name_exact(dev, "cpu"))
+        .or_else(|| find(c"cpu-supply", c"cpu"))
         .and_then(|name| kernel::kvec![name].ok())
 }
 

---
base-commit: 579ff0cb0937741c6cc2202f0bd5372ec4389865
change-id: 20261219-perf-rcpufreq-static-supply-67ba1c735fc4

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


