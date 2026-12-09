Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842820;
	b=Sxzrsd9IpihW9rGEM4FTC28UK5a0Tjt2rxVRieEEefk90yJLS1P0n1UqnXhHnsOEwK9M
	 8Ngh67tQy/K+9XM5bZZRtzEQBQ8+gMxRe++wvGkA4sc0Enjegnh2+jUXwLrxvP4vvQk7r
	 R/OX2z6zgeWf3t8D0kAsFGT+/yk5z2PvIfv/1+SgzC6n6pU7+r2gMHf6tpUlaJL/cD32z
	 J+my1Bn5NMCxus7DK0qlgcvqSp8yWv6hWl5pEqM/xxZfho00Nn2e9rGbtc3IzMMbvNqfW
	 H5K05XSq9edif7vrrE5s287aJfbxlc1aLPaCe+uzofpDIWM6gFADUdEi0Otn2eaFiLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842820;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=H1sidIIm88EDvHWMpK5OHYbjJHTczqQbUTJByoydel0=;
	b=ASj3LZt5iP935tmOtsYw+BaZEZWMTCFULVcgpELLs37nQbrYzfIzo/pC/AMUjGb2L7js
	 Z0niW7MqtzHx77UDcKvWIW6Ktqwv1ScWgLsiXLR+BQSPQsztIVt/RlDqOpMHnMvBsz4L+
	 yuZUhb9CyrmLLD3vAwaTOHEV0WsCoOnUGupWQ/niTfjnDW+ebA3F2K5dDLvUQ3m+R3t3+
	 kVytxJcR5z7iqG2lmjZv/dFU+WxEtDIloYlAC5z4qqytG2FvfUEkfo/athevPbXaGCC6E
	 4kyfGe9+VYonzvqYl1O/hePC1HcYKX5d3q1GLUlMaKFW7zuCUhaG9F2rF6NqrCPN3tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=hI+N7NId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4A6606A33A;
	Wed,  9 Dec 2026 19:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4A6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=hI+N7NId
ARC-Seal: i=1; a=rsa-sha256; t=1796842775; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=aUJK42Aaxl7zrBDABDV0OUDlA7y5RoqaXxENY4s58JN/9L9DkOExB97mZodBBhkki5iQWvXveSwAseIgzCBpnlYS6n9WPlICmckAe08tg/hZ3pRieHaykML6IWAenMpCIsN9Dr7c+qFL9pxnTiI5wuvRmfCms6/gn1jSaC8v8es=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796842775; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=H1sidIIm88EDvHWMpK5OHYbjJHTczqQbUTJByoydel0=; 
	b=MmHcFRlhAk1iGOaZybwpno0DAHgqeZXxLZ6qbDazb6cG4uA1kljLUyV//mVJ47SHiQrZCM7ygIb+Poh/ThRzXWKgBvLLgncaNLYVR6DqDRkuOQUGv0O1BFnqXCBqMj5RL1TxiTACgsALh3Qy1YNPJkf76QFLb9XbGeYa62x2hSM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=hI+N7NIdKcwGE1JejdlsunT3EB10lEKSFtG6CbesSkt0WabJ7TEq4UZkZXdySIusin/h4DsSL2GtR0K1WCwcsokZNVqa6W2QIEYd0rN4DE4nIZl5AsLZFg1dhMYBrwOJNU95/qfpX6WpDKQIv7CXOjcKUC5jNl4kJHsdZalgG4A=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=H1sidIIm88EDvHWMpK5OHYbjJHTczqQbUTJByoydel0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796842774051783.3235393752756;
	Wed, 9 Dec 2026 10:59:34 -0800 (PST)
From: Daniel Almeida <daniel.almeida@collabora.com>
Date: Wed, 09 Dec 2026 15:58:45 -0300
Subject: [PATCH v7 1/5] rust: clk: use 'kernel vertical style' for imports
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-clk-type-state-v7-1-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
In-Reply-To: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Convert all imports to use the new import style. This will make it easier
to land new changes in the future. Drop the `Result` import, which the
prelude already provides.

No change of functionality implied.

Link: https://docs.kernel.org/rust/coding-guidelines.html#imports
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Onur Özkan <work@onurozkan.dev>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Acked-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Daniel Almeida <daniel.almeida@collabora.com>
---
 rust/kernel/clk.rs | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/clk.rs b/rust/kernel/clk.rs
index f04f5c4a03d6..c73fe7c57251 100644
--- a/rust/kernel/clk.rs
+++ b/rust/kernel/clk.rs
@@ -96,11 +96,17 @@ mod common_clk {
     use super::Hertz;
     use crate::{
         device::Device,
-        error::{from_err_ptr, to_result, Result},
-        prelude::*,
+        error::{
+            from_err_ptr,
+            to_result, //
+        },
+        prelude::*, //
     };
 
-    use core::{ops::Deref, ptr};
+    use core::{
+        ops::Deref,
+        ptr, //
+    };
 
     /// A reference-counted clock.
     ///
@@ -119,9 +125,11 @@ mod common_clk {
     /// The following example demonstrates how to obtain and configure a clock for a device.
     ///
     /// ```
-    /// use kernel::clk::{Clk, Hertz};
+    /// use kernel::clk::{
+    ///     Clk,
+    ///     Hertz,
+    /// };
     /// use kernel::device::Device;
-    /// use kernel::error::Result;
     ///
     /// fn configure_clk(dev: &Device) -> Result {
     ///     let clk = Clk::get(dev, Some(c"apb_clk"))?;
@@ -293,9 +301,11 @@ fn drop(&mut self) {
     /// device. The code functions correctly whether or not the clock is available.
     ///
     /// ```
-    /// use kernel::clk::{OptionalClk, Hertz};
+    /// use kernel::clk::{
+    ///     Hertz,
+    ///     OptionalClk,
+    /// };
     /// use kernel::device::Device;
-    /// use kernel::error::Result;
     ///
     /// fn configure_clk(dev: &Device) -> Result {
     ///     let clk = OptionalClk::get(dev, Some(c"apb_clk"))?;

-- 
2.56.1

