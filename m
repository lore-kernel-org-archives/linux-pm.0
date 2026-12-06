Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579349;
	b=O9SYiNTZ1SU36XZgjW5WMWqgp332N681wOXai3bRV7nUcqXk3DtSqbE3ahiVKD8J5FEj
	 nFQZfSiwQOiM9ZHRJrK9hgXRROvQK0tJw5orofKnAusSultwpAAEh7sf0wQ6V/zaUd1qr
	 4OAGZwssrd/Ff22+dh2VhqsaOUw32eO9s0qRukfu+2lLm+A9H+nm0mlBrS6+i1u0uApbz
	 86QGfd9kDG8zPyWJo+CQb/bkB/RpVio54jubCh6chjx71RRMiWyLPqoJpOGpoHUugBL6z
	 rqXE328H5nOavCSUm7CsEsS7FSg9PlAArvWhlZ6Tez4sy2lQ0eIomXWCNMUMJGnDeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579349;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=QtZ5Z/XAiMEl/2+ae//A7bupFtAjQjJBdscZE1AAYJI=;
	b=XTovW5LH3hw0dwBg524B7GJRlQaPnqnZ13CLJGRU5P4UJyQrotkVJp+1zOJ4vlHMrOoP
	 wdfOdXxRHph8XQ2g3735m1PZKTV6ZHVj7c1qUlXi7AjXezlvNNLq80DTsHWTf9w738xnc
	 WEmO2gCzAcjAnyz4/JEXxQ6X3bd+cjkPUpcSt08cC5Ndsn/r28o2sNy/kIl1chQ3yr/Ku
	 oBwShwvA9bXOgaGPV+dHffI40Xo9wS1w5ncaL0KuBnSjaXedsjBw2+IArh/ImftZHzi85
	 jstQhNufoXVJYYCpgTlzY+aX+IV2LKKYa3a4JHODfpgoPZjKNSWUXSkw3od3RmP5law==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=vWOeqIR2;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28922606A31F;
	Sun,  6 Dec 2026 17:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28922606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=vWOeqIR2
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jjCQn44qYz8ty7;
	Sun, 06 Dec 2026 18:49:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796579345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=QtZ5Z/XAiMEl/2+ae//A7bupFtAjQjJBdscZE1AAYJI=;
	b=vWOeqIR2zPbesCGdQT3p/eRScs6rziRENnLDS87zZBfSMmmcupCI0o/DczWzdsVEv7QB94
	MYXKuaACQB+rGiR8WwpLdPMqltQlKR6Ljp0ZhFSZ5K5UPUn8TbVd1e5reYEzoLv1RHTsuY
	H8RIGpduSpAZ/1vg2GL3epbPICZOWPuLtEpzgEg1V05OW+NB7q+ysUUplLww1smfDSwA4x
	7CH9yauXS+0NHAR4POqfH4aWz7HDLdvsUvFrxkOpsO0BweQLsPWJxblIJx+IkeAuOqPNeq
	dTL5hWFTfhMPX3UpgH8Iz5ctRdzVlZSLd+JADasT5kwx/v5YilYckrDzExE4FA==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Sun, 06 Dec 2026 18:49:01 +0100
Subject: [PATCH] rust: opp: Handle NULL OPP in `config_clks` callback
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-opp-config-clks-null-v1-1-69caa93a29d6@mailbox.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KsMf52BKFGKVyldiB3ToaKitARC7
 l7oO8A7MWWoTAQ6MeSrU1tFILMQ0ivWXVifCAS7Wm/s6rn1zqnVrDun8p5cP6Ww2fxmXczO3SI
 WQh+S9fi398d1/QAl76ZNZgAAAA==
X-Change-ID: 20261206-opp-config-clks-null-146425af558a
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, linux-pm@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796579343; l=3352;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=V/z38bhAgvd+SYm+ycKtmBvBBXTgfrE1W2k1arFeuQk=;
 b=5qj4afHA/WxbqkpmvSAclQNrgCGP7ar3D/Dmh6cmlgU+7IyyQBbV6oGd+UFjHDH4LaTMtx5Cr
 tQArh1Byl5VBBvme1I0CQxZ9/FTXNUz+qNjp8/GrFHZiX3hAdtt2nHM
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: so5j89p8brr6s8gqek3f5xhtbepq3z1x
X-MBO-RS-ID: 29a52093ec8053be9ca

`dev_pm_opp_set_rate()` calls `config_clks()` with a NULL OPP and a
pointer to the target frequency if the OPP table has no available OPPs.
The Rust trampoline assumes the OPP is always valid and creates a `&OPP`
from it, which is undefined behavior for a NULL pointer.

A driver implementing `ConfigOps::config_clks()` hits this from safe
code by calling `Table::set_rate()` before OPPs are added. No in-tree
driver implements it yet.

Pass the OPP as `Option<&OPP>` and the target frequency as
`Option<Hertz>`, matching the C contract that at least one of them is
provided.

Fixes: ce32e2d47ce6 ("rust: opp: Add abstractions for the configuration options")
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 rust/kernel/opp.rs | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
index 62e44676125d..528ab9cd38e9 100644
--- a/rust/kernel/opp.rs
+++ b/rust/kernel/opp.rs
@@ -292,8 +292,18 @@ pub enum SearchType {
 #[vtable]
 pub trait ConfigOps {
     /// This is typically used to scale clocks when transitioning between OPPs.
+    ///
+    /// At least one of `opp` and `freq` is provided. `opp` is `None` if [`Table::set_rate`] is
+    /// called for a table without available OPPs, `freq` is `None` if called from
+    /// [`Table::set_opp`].
     #[inline]
-    fn config_clks(_dev: &Device, _table: &Table, _opp: &OPP, _scaling_down: bool) -> Result {
+    fn config_clks(
+        _dev: &Device,
+        _table: &Table,
+        _opp: Option<&OPP>,
+        _freq: Option<Hertz>,
+        _scaling_down: bool,
+    ) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
@@ -516,18 +526,27 @@ extern "C" fn config_clks(
         dev: *mut bindings::device,
         opp_table: *mut bindings::opp_table,
         opp: *mut bindings::dev_pm_opp,
-        _data: *mut c_void,
+        data: *mut c_void,
         scaling_down: bool,
     ) -> c_int {
         from_result(|| {
             // SAFETY: 'dev' is guaranteed by the C code to be valid.
             let dev = unsafe { Device::get_device(dev) };
+            let opp = if opp.is_null() {
+                None
+            } else {
+                // SAFETY: 'opp' is non-null and guaranteed by the C code to be valid.
+                Some(unsafe { OPP::from_raw_opp(opp)? })
+            };
+            // SAFETY: The OPP core passes either NULL (`dev_pm_opp_set_opp()`) or a pointer to
+            // the `unsigned long` target frequency (`dev_pm_opp_set_rate()`), valid for this call.
+            let freq = unsafe { data.cast::<c_ulong>().as_ref() }.map(|freq| Hertz(*freq));
             T::config_clks(
                 &dev,
                 // SAFETY: 'opp_table' is guaranteed by the C code to be valid.
                 &unsafe { Table::from_raw_table(opp_table, &dev) },
-                // SAFETY: 'opp' is guaranteed by the C code to be valid.
-                unsafe { OPP::from_raw_opp(opp)? },
+                opp,
+                freq,
                 scaling_down,
             )
             .map(|()| 0)

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261206-opp-config-clks-null-146425af558a

Best regards,
-- 
Maurice Hieronymus <mhi@mailbox.org>

