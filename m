Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505032;
	b=RMub0YnKycyfKVB8PxPWXZG/0liooQBOG+eeuI96T2q07/OLLu6mWcP2ZLF8VgRPACPe
	 2S6TbReMKmcdckPZsjC7FIZWxFqgGFanwJ/U5mPevhjSiF5JK0jq4y6W/R0L55N7BmP6+
	 DYvd4cGBcXhCqOteMRjmJsMgvaCIhuv6h3T9vtW3OO13Hz6NrnCR3wSj1DQTLFSh9VuHy
	 eLWH2GcqoluzijHALS7SxI1XTuWYsaPfvfUAWgoxOJcX1uqN7qLxbnZ0Y9dBEEYs5V1i6
	 Ok578ThxbDi2r/UNCwNZu0LZs3HtK4UeCD9AD3A3Yuud77WWa44F0fo3asBhWHPvhHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505032;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t4ebFFXQ/p2b5x4uXeGqUxVv1G3mxuKGuVRLZ/9MmJo=;
	b=qd7O3TfxYReCfAMcjGWnUHeE3WRbRvd/ZhO8WfhVM/w5jmE/xPmBoQqxb6aYbCs7udTI
	 MROnY+Swld2bPW1BjDt32JwexhqwaPkjvjZiJm7warDQMDUMqBN6iPkarDEcSba7ActC0
	 lXhScGaGM0QgOvzFzZiLFWlYchZCp1sCK+EypW21b9YaBC8wGWbsW5bisSCBdUSM0dKdl
	 /maon8n5UiZj6D4q3dtIubGyc+FDCpZm/e9Wj07H5twKfYCc2ss5HmHQcXSAAXRp1lpcQ
	 b7iJU0OaJUjKIL8QHQVoRsPjwuatamHBdChREnjqd3L0eWUma3xLCLU3WAWab1Sig5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="F0/1g1eM";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66531606A333;
	Thu, 17 Dec 2026 10:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66531606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=F0/1g1eM
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 139DB1476;
	Thu, 17 Dec 2026 02:57:08 -0800 (PST)
Received: from e143943.arm.com (unknown [10.57.22.59])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 676F53F628;
	Thu, 17 Dec 2026 02:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797505030; bh=Tp8CAjB574nTVcCjLZfU6GTkp1AR9KB62vJLfmw0TRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=F0/1g1eM0/U+RGlK+MAP4b1TK7OYzKyGDuL/33N6RDu6SIQGtopGsv4l5dDwq5iyd
	 V4uj4EJNIQ5WluJ0rQOcoR5coNHc7VJ9nV8CZEjnerhe6z7cE3P+U+IrVb82vvuwQe
	 yXI2apZ/kIWvv+IofIUtA8scG0qHvOlbwh7FjKww=
From: Beata Michalska <beata.michalska@arm.com>
To: ojeda@kernel.org,
	dakr@kernel.org,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	aliceryhl@google.com
Cc: boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	boris.brezillon@collabora.com,
	work@onurozkan.dev,
	samitolvanen@google.com,
	acourbot@nvidia.com,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v7 3/3 DO NOT MERGE] drm/tyr: enable runtime PM
Date: Thu, 17 Dec 2026 11:55:45 +0100
Message-ID: <20261217105624.3301134-4-beata.michalska@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217105624.3301134-1-beata.michalska@arm.com>
References: <20261217105624.3301134-1-beata.michalska@arm.com>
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

Add runtime PM support to the Tyr platform driver.

Signed-off-by: Beata Michalska <beata.michalska@arm.com>
---
 drivers/gpu/drm/tyr/driver.rs | 214 ++++++++++++++++++++++++++--------
 drivers/gpu/drm/tyr/file.rs   |   4 +-
 2 files changed, 165 insertions(+), 53 deletions(-)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index a2fa7350f144..9a93fca87b1d 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -6,10 +6,11 @@
         OptionalClk, //
     },
     device::{
+        pm::{self, *}, //
         Bound,
         Core,
         Device,
-        DeviceContext, //
+        DeviceContext,
     },
     dma::{
         Device as DmaDevice,
@@ -21,17 +22,13 @@
         poll,
         Io, //
     },
-    new_mutex,
     of,
     platform,
     prelude::*,
     regulator,
     regulator::Regulator,
     sizes::SZ_2M,
-    sync::{
-        aref::ARef,
-        Mutex, //
-    },
+    sync::aref::ARef,
     time, //
 };
 
@@ -55,21 +52,8 @@
 
 pub(crate) struct TyrPlatformDriver;
 
-#[pin_data(PinnedDrop)]
-pub(crate) struct TyrPlatformDriverData<'bound> {
-    #[pin]
-    _reg: drm::Registration<'bound, TyrDrmDriver>,
-}
-
-/// Data owned by the DRM [`Registration`].
-///
-/// This data can have references tied to the parent platform device binding scope
-/// and is accessible only while the DRM device is registered with userspace.
 #[pin_data]
-pub(crate) struct TyrDrmRegistrationData<'drm> {
-    /// Parent platform device.
-    pub(crate) pdev: &'drm platform::Device<Bound>,
-
+pub(crate) struct TyrHW<'bound> {
     /// Firmware sections.
     #[pin]
     #[uses('mmu: invariant)]
@@ -80,17 +64,55 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
     #[uses('iomem: invariant)]
     mmu: Mmu<'iomem>,
 
-    #[pin]
-    clks: Mutex<Clocks>,
-
-    #[pin]
-    regulators: Mutex<Regulators>,
-
     /// GPU MMIO register mapping.
-    pub(crate) iomem: IoMem<'drm>,
+    pub(crate) iomem: IoMem<'bound>,
 
     /// GPU information read from hardware during probe.
     pub(crate) gpu_info: GpuInfo,
+
+    clks: Clocks,
+    _regulators: Regulators,
+}
+
+#[pin_data(PinnedDrop)]
+pub(crate) struct TyrPlatformDriverData<'bound> {
+    #[pin]
+    #[uses('pm: invariant, 'hw)]
+    _reg: drm::Registration<'pm, TyrDrmDriver>,
+    // This needs to be dropped after drm::Registration as that one
+    // borrows PMContext.
+    #[pin]
+    #[uses('hw: invariant)]
+    pub(crate) pm: pm::Registration<'hw, TyrPlatformDriver>,
+    #[pin]
+    hw: TyrHW<'bound>,
+}
+
+#[pin_data]
+pub(crate) struct TyrPMRegistrationData<'pm>
+where
+    exists<'bound>: 'pm,
+{
+    #[uses('bound: invariant)]
+    pub(crate) hw: &'pm TyrHW<'bound>,
+}
+
+/// Data owned by the DRM [`Registration`].
+///
+/// This data can have references tied to the parent platform device binding scope
+/// and is accessible only while the DRM device is registered with userspace.
+#[pin_data]
+pub(crate) struct TyrDrmRegistrationData<'drm>
+where
+    exists<'bound>: 'drm,
+{
+    /// Parent platform device.
+    pub(crate) pdev: &'drm platform::Device<Bound>,
+
+    /// Runtime PM context owned by the PM Registration
+    pub(crate) pm: PMContext<'drm, 'drm, TyrPlatformDriver>,
+    #[uses('bound: invariant)]
+    pub(crate) hw: &'drm TyrHW<'bound>,
 }
 
 fn issue_soft_reset(dev: &Device, iomem: &IoMem<'_>) -> Result {
@@ -123,6 +145,7 @@ impl platform::Driver for TyrPlatformDriver {
     type IdInfo = ();
     type Data<'bound> = TyrPlatformDriverData<'bound>;
     const OF_ID_TABLE: Option<of::IdTable<Self::IdInfo>> = Some(&OF_TABLE);
+    const DEV_PM_OPS: Option<pm::OpsRef<Self>> = Some(TYR_PM_OPS.pm_ops());
 
     fn probe<'bound>(
         pdev: &'bound platform::Device<Core<'_>>,
@@ -140,6 +163,10 @@ fn probe<'bound>(
             let mali_regulator = Regulator::<regulator::Enabled>::get(pdev.as_ref(), c"mali")?;
             let sram_regulator = Regulator::<regulator::Enabled>::get(pdev.as_ref(), c"sram")?;
 
+            let mut pm_configs = KVec::<PMConfig<TyrPlatformDriver>>::with_capacity(2, GFP_KERNEL)?;
+            pm_configs.push(PMConfig::AutoSuspend(true), GFP_KERNEL)?;
+            pm_configs.push(PMConfig::AutoSuspendDelay(300), GFP_KERNEL)?;
+
             let request = pdev.io_request_by_index(0).ok_or(ENODEV)?;
 
             let iomem = request.iomap_sized::<SZ_2M>()?;
@@ -162,30 +189,60 @@ fn probe<'bound>(
             let ddev = ARef::from(&*unreg_dev);
 
             Ok(try_pin_init!(TyrPlatformDriverData {
-                // SAFETY: `_reg` is stored in `TyrPlatformDriverData` and dropped when the
-                // driver is unbound; it is never forgotten.
-                _reg <- unsafe { drm::Registration::new(
-                    pdev.as_ref(),
-                    unreg_dev,
-                    try_pin_init!(TyrDrmRegistrationData {
-                        iomem,
-                        gpu_info,
-                        mmu <- Mmu::new(pdev.as_ref(), iomem, gpu_info),
-                        fw <- Firmware::new(pdev.as_ref(), iomem, &ddev, mmu.get_ref(), gpu_info),
-                        _: { fw.boot()?; },
-                        pdev,
-                        clks <- new_mutex!(Clocks {
-                            core: core_clk,
-                            stacks: stacks_clk,
-                            coregroup: coregroup_clk,
-                        }),
-                        regulators <- new_mutex!(Regulators {
-                            _mali: mali_regulator,
-                            _sram: sram_regulator,
-                        }),
-                    }),
-                )},
-                _: { dev_dbg!(pdev, "Tyr initialized correctly.") },
+                hw <- {
+                        try_pin_init!(TyrHW {
+                            iomem,
+                            gpu_info,
+                            mmu <- Mmu::new(pdev.as_ref(), iomem, gpu_info),
+                            fw <- Firmware::new(pdev.as_ref(), iomem, &ddev, mmu.get_ref(), gpu_info),
+                            clks: Clocks {
+                                core: core_clk,
+                                stacks: stacks_clk,
+                                coregroup: coregroup_clk
+                            },
+                            _regulators: Regulators {
+                                _mali: mali_regulator,
+                                _sram: sram_regulator,
+                            },
+                            _: { fw.boot()?; },
+                        })
+                },
+                pm <- {
+                    let hw_ref = hw.get_ref();
+
+                    // SAFETY: `pm` is owned by the driver data and remains accounted for
+                    unsafe {
+                        pm::Registration::new(
+                            pdev,
+                            &TYR_PM_OPS,
+                            Some(pm_configs),
+                            pin_init!(TyrPMRegistrationData{hw: hw_ref}),
+                            pm::RuntimeStatePayload::Active(
+                                TyrRuntimePMPayload {
+                                    clks: &hw_ref.clks,
+                                    _regulators: &hw_ref._regulators,
+                            })
+                        )
+                    }
+                },
+                // Activate the PM rRegistration to be able to obtain a reference to the PMContext
+                _: { pm.activate()?; },
+                _reg <- {
+                    // SAFETY: `_reg` is owned by the driver data and is not forgotten.
+                    unsafe {
+                        drm::Registration::new(
+                            pdev.as_ref(),
+                            unreg_dev,
+                            try_pin_init!(TyrDrmRegistrationData {
+                                pdev,
+                                pm: pm.get_ref().get_ctx()?,
+                                hw: hw.get_ref(),
+                            }),
+                        )
+                    }
+                },
+
+                _: { dev_dbg!(pdev, "Tyr initialized correctly."); },
             }))
         })
     }
@@ -239,3 +296,58 @@ struct Regulators {
     _mali: Regulator<regulator::Enabled>,
     _sram: Regulator<regulator::Enabled>,
 }
+
+pub(crate) struct TyrRuntimePMPayload<'a> {
+    clks: &'a Clocks,
+    _regulators: &'a Regulators,
+}
+
+static TYR_PM_OPS: pm::Ops<TyrPlatformDriver> = pm::Ops::new();
+
+#[vtable]
+impl PMOps for TyrPlatformDriver {
+    type Adapter = platform::Adapter<TyrPlatformDriver>;
+    type DeviceType = platform::Device<kernel::device::Bound>;
+    type RegistrationData<'a> = TyrPMRegistrationData<'a>;
+    type ActivePayload<'a> = TyrRuntimePMPayload<'a>;
+    type SuspendedPayload<'a> = TyrRuntimePMPayload<'a>;
+
+    fn runtime_suspend<'a, 'cb>(
+        _dev: &'cb Self::DeviceType,
+        _reg_data: &'cb Self::RegistrationData<'a>,
+        payload: Self::ActivePayload<'a>,
+    ) -> Result<Self::SuspendedPayload<'a>, (Self::ActivePayload<'a>, Error)>
+    where
+        'a: 'cb,
+    {
+        payload.clks.coregroup.disable_unprepare();
+        payload.clks.stacks.disable_unprepare();
+        payload.clks.core.disable_unprepare();
+        Ok(payload)
+    }
+    fn runtime_resume<'a, 'cb>(
+        _dev: &'cb Self::DeviceType,
+        _reg_data: &'cb Self::RegistrationData<'a>,
+        payload: Self::SuspendedPayload<'a>,
+    ) -> Result<Self::ActivePayload<'a>, (Self::SuspendedPayload<'a>, Error)>
+    where
+        'a: 'cb,
+    {
+        if let Err(e) = payload.clks.core.prepare_enable() {
+            return Err((payload, e));
+        }
+
+        if let Err(e) = payload.clks.stacks.prepare_enable() {
+            payload.clks.core.disable_unprepare();
+            return Err((payload, e));
+        }
+
+        if let Err(e) = payload.clks.coregroup.prepare_enable() {
+            payload.clks.stacks.disable_unprepare();
+            payload.clks.core.disable_unprepare();
+            return Err((payload, e));
+        }
+
+        Ok(payload)
+    }
+}
diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
index 78c2147328e1..ab3d1bc0aa83 100644
--- a/drivers/gpu/drm/tyr/file.rs
+++ b/drivers/gpu/drm/tyr/file.rs
@@ -90,8 +90,8 @@ pub(crate) fn dev_query(
                     set_uobj(
                         devquery.pointer,
                         devquery.size,
-                        reg_data.gpu_info.min_size(),
-                        &reg_data.gpu_info,
+                        reg_data.with_hw(|hw| hw.gpu_info).min_size(),
+                        &reg_data.with_hw(|hw| hw.gpu_info),
                     )?;
                     Ok(0)
                 }
-- 
2.43.0

