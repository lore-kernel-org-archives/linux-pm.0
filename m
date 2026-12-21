Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838877;
	b=DP/mtqiCdRMSUw2EQ/a8fxnLyefl7Lq93I+QzKRpeJNiouY19MdKc7ItTXjTEm6BFYFF
	 0vEELQXGQpis8vwxh1tfPuJAmGGRy7jt2m2fYTjmA66VdvHas9Rnz70iPeux3f9KnRH3M
	 Mi1IJHUV3p9mJssfaBEjYET2pO9DLyk4t/sv21uS2r3Awakz1acKpiRhHO7Ha8KxhwAAW
	 KFxAZ1rYyvdxuA+ecj6l35mU811fjdgBenkFv0c5G3kchYrosNjZhMMF94UN0I5DRwj9o
	 +wWM1QTAIG1HG/uwQW55GifhN6YiTlA8KCQN1dlrRvLn1zvc8GvKtn57V31wvZGoA4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ouefniT2717UXR3doVSlWsF7iArLF6lZvJHSlbR6wdw=;
	b=dG1UKuaRUEAPY4siGW9ru8IZpg63eANw1xxnyLyyxM+3gERv5KT9viypkpugLTFENbsT
	 x7GFYoUYg49p9MgR3833nzVOmyFCydTXfp73+iG7ynjnCkWhMDeAlI5uxko8I5tJkEZuB
	 Phd5AlJI9X2uCyNNiyETLY8fEHMf97cNwKW99HIN/wfH85ZWFvvaOSAmfc+nnD9IMibN9
	 TQXE1Yn0WDCifpDHIW4HPgFpS6q8saJV0u3n+CuB6sd1oTp1maCuS4po0Z9mKdiS7uew3
	 vlRq+FSplJJjenDBvg7n5qc68L1bgXTo2Vht9nndN9IffEeNKRom8ME/EiyXTXfaR4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwqWqLuF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48212606A31A;
	Mon, 21 Dec 2026 07:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwqWqLuF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797838877;
	b=a6/BvxF+vHTuyu4/bGFLnnQv7/dVP0qMWd9dbaja8OJIYXFjqJjzFcMZaE5dOCTbbVP5
	 DwvxaSRhWuEc0EyiU9dfHVVTLh+EmLPLCR58Pd/elubNjYqj+uviFQr8W+8+J+C7oRPgD
	 yVbfSxt5LG84kfevP7w7etu1AKFR4z/4ncF3eJYGTcI1Z0jY8k1qYTlCYSoK5+CivihwY
	 tpPkO1SU6hFkQ6np2+UPUW7bkBAkrRhWa7ka4fWnUaCeWm9e7MV9MRqNaVEqeAYlFggAN
	 DBOK1JM6zv42Qj+FzAGw3hLoP5pCRvaVciFuqQvrNDsKy/i19SLQnvRrxL3jq/IYHWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797838877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ouefniT2717UXR3doVSlWsF7iArLF6lZvJHSlbR6wdw=;
	b=tiHLuZjLAY7T3vMsKETNGiiKV5H464XfSL0cknRJQ5/cpvxAQqfzCFD6C+wNMPlCKwCc
	 49c8wgIzJ4RJSte+D+MGFM58DBx3h51ivPTnzRxgols+fuRU065L8hvucVXvxOiWE/3yW
	 jZrteXBYul2rKivjb9do9ZCoy0VVJ1RBdo9X7c8F46oBK2uWZS8b2cYLG+RgGoobwt0yy
	 xblyuKEZTI8fKM3pKmAP6uiuz3qwM8uxG6mduigbe0T9F84zB77q2amjBsejIf3pHo2PJ
	 ZayITgl5B77l1UEfliXWhxRBxNEqXnwsnZ5/7ndQsbUH6tAxwWnC1zIXL7IT/A7lDqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5514C1F000D9;
	Mon, 21 Dec 2026 07:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838877;
	bh=ouefniT2717UXR3doVSlWsF7iArLF6lZvJHSlbR6wdw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cwqWqLuFHuEHF32jqbMMtVIYRDYdMPj5p6upY0EwpTPD+A1aMV26y7MvfAuxqO1WK
	 REev6ltPpbGPrDKBEH89qIXNEF5ACQYvkNSU26WDQZfRXF1OIftbwARQlYW+btgG65
	 5UkuSH2NDB1/GweH7apkuHnE9Zu71zgaxiJ1n5apgovtzJHLgf44p5eyy2O02O4BGN
	 KtBDDxYvqeXn9Be8IIDZTzCSJaZHz2gu6FeZvQzXGaqApjhoPOdoQGx5K1PRfvKX4k
	 ZntIlrhdo5CA/C31hqcL8TbDZKl3nu458r/DDbi1WN7/e9SC791mciYLv++Ahovr9Z
	 n2TcfaCPWsAjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D557B56011;
	Mon, 21 Dec 2026 07:41:15 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 08:41:07 +0100
Subject: [PATCH v2] cpufreq: rcpufreq_dt: Propagate supply allocation
 failures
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
Message-Id: <20261221-perf-rcpufreq-static-supply-v2-1-7af1cc2ae89c@gmail.com>
X-B4-Tracking: v=1; b=H4sIABLYKGsC/43Oyw6CMBCF4VcxXTtKyy248j0Mi3Y6QA2X2gKRE
 N5digu3Lv/J5MtZmSdnyLPbaWWOZuPN0O8hzieGjexrAqP3ZiISGRe8AEuuAod2qhy9wI9yNAh
 +srZdIMuV5JjHaYUJ2wXrqDLvQ3+U3/aTehKOgQwfSnoC5WSPTTiFvP7wQw1vjfHj4JZj5cwD9
 9+gmQOHotBxnmpNGCX3upOmveDQsXLbtg+r2Nrf/wAAAA==
X-Change-ID: 20261219-perf-rcpufreq-static-supply-67ba1c735fc4
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, linux-pm@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797838875; l=3508;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=8Eq//KzlrJwjcxuaNJGyrtaHG+6lupomsf9BeLjzj3k=;
 b=NasrEl750aigh5HTflA0vRcyUAcQJXa4sFHMqQ0BFhC4c04DKeQ2NHoADn4FRajlQxBUnu9AT
 cWFgsp2FQeNAMcKvGUPrVmEyrWVQvYLkYtwMnjs3/kxMyqD3quftUG9
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

find_supply_names() returns None both when the device tree has no
supply property and when an allocation fails. As a result, init()
can skip regulator configuration even when a supply is present.
On CPU0, an allocation failure can also cause the driver to fall
back to "cpu" despite the presence of "cpu0-supply".

Look up the supply using static property names and return a borrowed
name, as cpufreq-dt does. Prefer "cpu0-supply" on CPU0 and only try
"cpu-supply" there if the legacy property is absent.

Allocate the CString and its vector in init() so that either failure
returns -ENOMEM. This also avoids allocating temporary property names.

Fixes: 06149d8f2216 ("cpufreq: Add Rust-based cpufreq-dt driver")
Reported-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Closes: https://lore.kernel.org/r/ae31bf4e-72a2-4503-a444-0b6152c75c9d@oss.qualcomm.com
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
Changes in v2:
- Select the supply without allocating, as suggested by Zhongqiu Han.
- Return -ENOMEM from init() if allocating the name or vector fails.
- Add Fixes, Reported-by and Closes tags.
- Link to v1: https://patch.msgid.link/20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com
---
 drivers/cpufreq/rcpufreq_dt.rs | 31 +++++++++++++------------------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 656bc960f5418f..e18c176f60bb13 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -22,23 +22,16 @@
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
+/// Finds the CPU supply name in the device tree.
+fn find_supply_name(dev: &Device, cpu: cpu::CpuId) -> Option<&'static CStr> {
+    let node = dev.fwnode()?;
 
-/// Finds supply name for the CPU from DT.
-fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
-    // Try "cpu0" for older DTs, fallback to "cpu".
-    (cpu.as_u32() == 0)
-        .then(|| find_supply_name_exact(dev, "cpu0"))
-        .flatten()
-        .or_else(|| find_supply_name_exact(dev, "cpu"))
-        .and_then(|name| kernel::kvec![name].ok())
+    // Older device trees use "cpu0-supply" for CPU0.
+    if cpu.as_u32() == 0 && node.property_present(c"cpu0-supply") {
+        return Some(c"cpu0");
+    }
+
+    node.property_present(c"cpu-supply").then_some(c"cpu")
 }
 
 /// Represents the cpufreq dt device.
@@ -75,8 +68,10 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
 
         mask.set(cpu);
 
-        let token = find_supply_names(dev, cpu)
-            .map(|names| {
+        let token = find_supply_name(dev, cpu)
+            .map(|name| {
+                let names = kernel::kvec![CString::try_from(name)?]?;
+
                 opp::Config::<Self>::new()
                     .set_regulator_names(names)?
                     .set(dev)

---
base-commit: 579ff0cb0937741c6cc2202f0bd5372ec4389865
change-id: 20261219-perf-rcpufreq-static-supply-67ba1c735fc4

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


