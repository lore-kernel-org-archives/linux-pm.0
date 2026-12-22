Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899225;
	b=bC0orIp91MKJowDIfZJrMeAT+EmuVnxArEGCJCsjUSIsMdpi2QzN145Chk8xVyJcGw6g
	 2Qn8XD5cAfQRClsKCKk6uQG6GTYClRkJWyUvdZBJvwnwYxd1XKditrDwtHiSpKXWgffAn
	 7/hH3wFsoDATHevJmxnFSJ4MawRb4u6Or89T/jnJmyGDcs0EaW6b1v8XuPIdF8spBHJ07
	 DA9f+duPU0vLlY95KbKppf0t8tBV07M64THXEAR8klm/TK/qsVS+e4cnUoHFwFT/dq2hi
	 QKMBj36D/IFHheHztbBLXTCEl1BWq+ybeU7j2Ia+U/gvGgY3mZryKofL6aLQST/K9tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899225;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hMvmxTUBTcJqXRjba31dwIhoaWRs6GBlgtxpffeevc=;
	b=VXf+osnA5DyYrQXwsAHQ4olX5VCIeFYRHrtZntFOhmGXV1gR02bN2aEWIJGAw8EJyEWk
	 ZyaSc5KTyzmFj4Yfse8uB5umjoMufwGOj3RLN627KlJ0czkQ8Xuh6C/fU+B2ZAG6R0QJp
	 HAhWkrwWXTGxjQ7TE7Z7OCoceVjWQg3q0AODF1Ld/Bo73vwOft8QO00mvVGQ3iP1X+lOp
	 GqYxxaobF5+v8jtGarSYKjAuleLcN9YxgWD3A9+5KQWc85MOxrieDw/oJ0wfY8WG9vhVA
	 UWGacmW1kh0bKS3QgrytOd0AXabk+BvH0tZUUoFQqaoB62v1nQFliWfjWu33dM+qaOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To1RU+TZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487C0606A334;
	Tue, 22 Dec 2026 00:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To1RU+TZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899225;
	b=MzlmPyA7W8YtL7s/CITvjZpnX4YmA1RNBTpdwSPwAI/VbLmdKVQ0ZceIPOq+OkwlBIkn
	 U+QnTQDr6LzIM9Z84eNBU9+kKOXysfVGta6/C4ScKNZ0UquRAM1VkdtKTBx8DeeRwSztE
	 fe6hdfoxp4Is5gqmRbu34QijjOXKHVvSsuD82iyNErtKOtENXqoi+ndFeJBLuXXHmG3W4
	 wcEZ4TXqKl1yL7/9kIJxsAMTX8H8gFPDULvHzL46bU0dbQaQpU9fsJ6XqCzfAVdhkKVjC
	 Y72QCpo4mrg7ybr4hlT7aNiYygMxdFR4EePolEpEC0vCsPwMcuqD2jI65HXSUq+oiaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899225;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hMvmxTUBTcJqXRjba31dwIhoaWRs6GBlgtxpffeevc=;
	b=P8J2ej7j36KH5wJWZg+QivlgU4ZWzuTmsTEOI5hyHKY+7lTCSIqeXMrpKmWHhlyRMjSC
	 1ZnAVRs+XA5Oz8qB7lCkoB7qwef/6HHz8ZuTv7IdN5je+Km5lZnMUJu+czan5ssCJWih8
	 9mnwK4n5KUWIf/F+6qB61ghPV3v3gF90u0ux/ml5J3OcKxMmkxb1Hc/trdOO/yQUTen/V
	 R7r16Rl/s4jYUMlvLtF03MoC3yLgDtnxuaCdzcKeTiH2jQcEb7MaFlQblygHYXC0DLwAU
	 AUEbelXNROxK3hb4/wSBUZJMd8VWNOZUrlB5+T8aqJ87zwmO6YBKaSb5yYfBzBCMGPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1922B1F000DA;
	Tue, 22 Dec 2026 00:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899225;
	bh=5hMvmxTUBTcJqXRjba31dwIhoaWRs6GBlgtxpffeevc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=To1RU+TZQYgQ2GvJAHCyE0Q9AYU1AsXFUBjOtZfaZZvAN/k7H+KkZzIUNeTln2HgX
	 gshA6LM8h9BY3YeAYejsj3XTKTooroshr9WRglu8fdEzAx7mn+iClo7qRin/47fw1B
	 2hGioy3nvB3CLaVvD7MkCqpe2gXRwxkLqaDjxF2WBqxi3jUOhldLYNQXXHz5+Eq5tU
	 pq8GuQRu5Tf9FpSMKZxEQEsRBQrMRA4W4ccFPgjFlIWelNN9rC9ikoLHMr/51uTly6
	 B+ob4MQvy6LgDeNn3JYnYGSDOjx5iTHD/IhdpP0ETdm69d2gVjz4MvNxw9pC625+Qd
	 tSPRLoNWGygxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C94A5656E;
	Tue, 22 Dec 2026 00:27:03 +0000 (UTC)
From: Jez Ng via B4 Relay <devnull+jez.sfcompute.com@kernel.org>
Date: Tue, 22 Dec 2026 00:27:03 +0000
Subject: [PATCH v2] thermal: intel: hfi: Disable HFI left enabled by a
 previous kernel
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
Message-Id: <20261222-hfi-kexec-v2-1-beb4b65626f3@sfcompute.com>
X-B4-Tracking: v=1; b=H4sIANbDKWsC/02Nyw6CMBBFf4XM2ppSy0NW/odhYctURiMlbSEY0
 n+3YExc3Zzk5NwVPDpCD022gsOZPNkhgThkoPvbcEdGXWIQXJQ5FxXrDbEnLqgZVlqqyhS1VAj
 JHx0aWvbWtf2yn9QDddgCm9GTD9a997M537xft/7rzjnj7FyU4iQ7bZRQF2+0fY1TwGNaaGOMH
 9zVwHW4AAAA
X-Change-ID: 20261027-hfi-kexec-e7c4b7f584be
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Ricardo Neri <ricardo.neri-calderon@linux.intel.com>, 
 Len Brown <len.brown@intel.com>, 
 Stanislaw Gruszka <stanislaw.gruszka@linux.intel.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Jez Ng <jez@sfcompute.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797899223; l=8551;
 i=jez@sfcompute.com; s=20261027; h=from:subject:message-id;
 bh=p1kRwbPkEI2ZhkLxnyu3TVklMLfd7mwZVmaXKLEHJro=;
 b=/55jQgNleaCek0OHQRb3XMHgTFRLzt6zMkFCLfBRpirr0pl0t/A989y1dUleX7xGYM8C/Lz3Z
 abwVoy2o8mJCS8OQ/I+Nz+PjPQUqKe924xvH/hPi7RCVuRUKhaI0UMK
X-Developer-Key: i=jez@sfcompute.com; a=ed25519;
 pk=e8QxvBomwv96udVoo4EZvgPDtnl1YbPysb3vNdKi8JA=
X-Endpoint-Received: by B4 Relay for jez@sfcompute.com/20261027 with
 auth_id=1337
X-Original-From: Jez Ng <jez@sfcompute.com>
Reply-To: jez@sfcompute.com
Content-Transfer-Encoding: 7bit

From: Jez Ng <jez@sfcompute.com>

Since commit b33f3d2677b8 ("thermal: intel: hfi: Enable HFI only when
required"), the kernel only programs HFI when a thermal netlink client
subscribes to events. Before that, the first CPU of each package to come
online wrote a fresh table address and enabled HFI, which replaced any
setup a previous kernel left behind.

Now, if the previous kernel left HFI enabled, for example across kexec,
nothing touches it. Hardware keeps writing updates into the previous
kernel's table, which is free memory in this kernel and can be allocated
for anything. On dual-socket Sapphire Rapids systems kexec'ing from a 6.1
kernel into 7.0, these writes corrupted the inode hash table and caused
oopses in find_inode_fast().

Disable stale HFI first thing in intel_init_thermal(), which runs at CPU
identify time: from start_kernel() for the boot CPU (SYSTEM_BOOTING) and
from smp_init() for APs (SYSTEM_SCHEDULING). This also covers kernels
built with CONFIG_INTEL_HFI_THERMAL=n. Since intel_init_thermal() also
runs on post-boot CPU hotplug and resume, skip the check once
system_state >= SYSTEM_RUNNING when CONFIG_INTEL_HFI_THERMAL is enabled
so an incoming CPU does not disable an active HFI instance.

A package with no CPU online at boot (e.g. with maxcpus= or nr_cpus=)
keeps writing to the previous kernel's table until one of its CPUs comes
online later. Keep a check in intel_hfi_online() to catch such a package
when it first comes online; with the earlier check in
intel_init_thermal(), that is the only case where intel_hfi_online() can
find HFI enabled. Log a warning mentioning potential memory corruption in
both paths, since writes may already have occurred. Only the previous
kernel's syscore shutdown callback (commit 437ce3015e51 ("thermal: intel:
hfi: Disable HFI on shutdown and kexec")) protects the window before a
CPU in the package comes online; this covers previous kernels that do
not.

If a thermal netlink client subscribes later, HFI is re-enabled with this
kernel's table on processors that honor subsequent writes to
MSR_IA32_HW_FEEDBACK_PTR (some processors ignore writes after the first
one following reset and keep writing to the initial table).

Also update the kernel-doc of intel_hfi_online(), which still described
it as always enabling HFI.

Fixes: b33f3d2677b8 ("thermal: intel: hfi: Enable HFI only when required")
Cc: stable@vger.kernel.org
Suggested-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Signed-off-by: Jez Ng <jez@sfcompute.com>
---
Changes in v2:
- Rebase onto linux-pm/linux-next (7161004595a7) and drop patch 1 (applied
  as commit 437ce3015e51).
- Disable stale HFI early in intel_init_thermal() (guarded by
  system_state >= SYSTEM_RUNNING when CONFIG_INTEL_HFI_THERMAL=y), keeping
  the intel_hfi_online() check only for packages with no CPU online at
  boot (e.g. maxcpus=/nr_cpus=).
- Change pr_info() to pr_warn() mentioning potential memory corruption.
- Qualify the re-enable sentence in the changelog for CPUs that ignore
  subsequent writes to MSR_IA32_HW_FEEDBACK_PTR.
- Retested on dual-socket Sapphire Rapids (Xeon Platinum 8462Y+, family 6
  model 143 stepping 8, microcode 0x2b000650):
  - Normal kexec from unpatched 7.0: stale HFI disabled on CPU 0 at 6.29s
    and CPU 32 during smp_init() before 6.44s (ahead of ACPI init at
    9.50s); post-boot CPU 1 offline/online left active HFI enabled.
  - Kexec with maxcpus=1: CPU 0 disabled package 0 in intel_init_thermal();
    post-boot online of CPU 32 hit the intel_hfi_online() fallback for
    package 1.
  - Verified on the same host that subsequent MSR_IA32_HW_FEEDBACK_PTR
    writes are honored across two distinct mlocked pages (after clearing
    HFI_UPDATED, hardware wrote fresh tables to each new address and left
    prior pages untouched).
- Link to v1: https://patch.msgid.link/20261028-hfi-kexec-v1-0-956234dcfb2b@sfcompute.com

The v2 edits, testing, and changelog updates were done via Claude Code
(Gemini 4 Neon), and I reviewed all of it.
---
 drivers/thermal/intel/intel_hfi.c   | 26 +++++++++++++++++++-------
 drivers/thermal/intel/intel_hfi.h   |  4 ++++
 drivers/thermal/intel/therm_throt.c | 27 +++++++++++++++++++++++++++
 3 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/intel_hfi.c
index ddecb2901ac3..651abd8b8797 100644
--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -51,7 +51,6 @@
 
 /* Hardware Feedback Interface MSR configuration bits */
 #define HW_FEEDBACK_PTR_VALID_BIT		BIT(0)
-#define HW_FEEDBACK_CONFIG_HFI_ENABLE_BIT	BIT(0)
 
 /* CPUID detection and enumeration definitions for HFI */
 
@@ -418,13 +417,15 @@ static bool hfi_disable_if_enabled(void)
 }
 
 /**
- * intel_hfi_online() - Enable HFI on @cpu
- * @cpu:	CPU in which the HFI will be enabled
+ * intel_hfi_online() - Set up HFI on @cpu
+ * @cpu:	CPU that is coming online
  *
- * Enable the HFI to be used in @cpu. The HFI is enabled at the package
- * level. The first CPU in the package to come online does the full HFI
- * initialization. Subsequent CPUs will just link themselves to the HFI
- * instance of their package.
+ * The HFI is enabled at the package level. The first CPU in the package to
+ * come online does the full HFI initialization, including disabling HFI if a
+ * previous kernel left it enabled and no CPU in the package was online at
+ * boot. HFI is enabled only when there are thermal netlink clients.
+ * Subsequent CPUs will just link themselves to the HFI instance of their
+ * package.
  *
  * This function is called before enabling the thermal vector in the local APIC
  * in order to ensure that @cpu has an associated HFI instance when it receives
@@ -467,6 +468,17 @@ void intel_hfi_online(unsigned int cpu)
 	if (hfi_instance->hdr)
 		goto enable;
 
+	/*
+	 * A previous kernel may have left HFI enabled across kexec.
+	 * intel_init_thermal() disables it on CPUs online at boot, so this
+	 * only catches a package that had no CPU online during boot (e.g.
+	 * with maxcpus= or nr_cpus=). Only the previous kernel's syscore
+	 * shutdown callback protects the time before that.
+	 */
+	if (hfi_disable_if_enabled())
+		pr_warn("HFI was enabled on package %u by a previous kernel; disabled it. Memory may be corrupted.\n",
+			pkg_id);
+
 	/*
 	 * Hardware is programmed with the physical address of the first page
 	 * frame of the table. Hence, the allocated memory must be page-aligned.
diff --git a/drivers/thermal/intel/intel_hfi.h b/drivers/thermal/intel/intel_hfi.h
index 325aa78b745c..6dfeec35e2d3 100644
--- a/drivers/thermal/intel/intel_hfi.h
+++ b/drivers/thermal/intel/intel_hfi.h
@@ -2,6 +2,10 @@
 #ifndef _INTEL_HFI_H
 #define _INTEL_HFI_H
 
+#include <linux/bits.h>
+
+#define HW_FEEDBACK_CONFIG_HFI_ENABLE_BIT	BIT(0)
+
 #if defined(CONFIG_INTEL_HFI_THERMAL)
 void __init intel_hfi_init(void);
 void intel_hfi_online(unsigned int cpu);
diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/therm_throt.c
index 1688f6362f6f..6327b05e5d75 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -1382,12 +1382,39 @@ void __init therm_lvt_init(void)
 		lvtthmr_init = apic_read(APIC_LVTTHMR);
 }
 
+static void intel_hfi_disable_stale(struct cpuinfo_x86 *c)
+{
+	u64 msr_val;
+
+	if (!cpu_has(c, X86_FEATURE_HFI))
+		return;
+
+	/*
+	 * intel_init_thermal() also runs on post-boot CPU hotplug and resume.
+	 * Before SYSTEM_RUNNING (BSP in SYSTEM_BOOTING, APs in
+	 * SYSTEM_SCHEDULING), no netlink client can have enabled HFI.
+	 */
+	if (IS_ENABLED(CONFIG_INTEL_HFI_THERMAL) && system_state >= SYSTEM_RUNNING)
+		return;
+
+	rdmsrq(MSR_IA32_HW_FEEDBACK_CONFIG, msr_val);
+	if (!(msr_val & HW_FEEDBACK_CONFIG_HFI_ENABLE_BIT))
+		return;
+
+	wrmsrq(MSR_IA32_HW_FEEDBACK_CONFIG,
+	       msr_val & ~HW_FEEDBACK_CONFIG_HFI_ENABLE_BIT);
+	pr_warn("CPU%d: HFI was enabled by a previous kernel; disabled it. Memory may be corrupted.\n",
+		smp_processor_id());
+}
+
 void intel_init_thermal(struct cpuinfo_x86 *c)
 {
 	unsigned int cpu = smp_processor_id();
 	struct msr val;
 	int tm2 = 0;
 
+	intel_hfi_disable_stale(c);
+
 	if (!intel_thermal_supported(c))
 		return;
 

---
base-commit: 7161004595a766697526af856704f9cebad77ff6
change-id: 20261027-hfi-kexec-e7c4b7f584be

Best regards,
--  
Jez Ng <jez@sfcompute.com>


