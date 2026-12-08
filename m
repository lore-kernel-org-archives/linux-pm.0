Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772812;
	b=XjwWlC/AQGDNsrxjjCeLUqndnT50Pn2Hio7boc+lGc7j/b04Kq2DV9xBgVzEYeDHC6kL
	 gq6If/YSQiBTNjBq5/q0fg7HgJP/NLojuQeWm24Hm3GaFNU0L/nH++xmhz/ckD6pWVS8K
	 nw25c8T7VUkH+ZdAMl5nHWrfPABHJVg47+kgGZMTNUwK5NtB9Rfk9CkU9YVZ7Zx2CIkFr
	 gXPreNvgCQT1KON52TSDv9Litc0x8dy4jgu4RcUlTb+pD0+jx9SCLJMcXK3gsEMtqPuqE
	 WMw6vwnxW/gH49ae6wZH0aLlIuV83GTSfs+kLROMDTxVVRukY6t5kvfJdqv/tvoC6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
	b=paWpTFr3JweJAB0X6TAnS+Q1jPB4frDfaN7Im0tQWOgGT6MuGWYdzZsvp8tXjhCjeW0B
	 VliIZx0h0wYbknIj1/Npb1nCdyMJZtAt19uXeHKJIzNdSMlEHhVFm3YEuUfWyrbWwXBcx
	 dvcnmYdkrq7rXAJgLLrF7I0Kr1+2/PdH+7Bvs0EU1T4Q3lPen1LZ7BUWNKaPINkAKbcYr
	 QD5nFpRicrpR116khKetPEjb3xRcNyz4TcR/z/Jm4DPjhoSkov8jSsIHp0PIygnPia243
	 oYJs3W6mkOPqZ6APYkbzdYjnkVnTS7+B75zshe3uaKtdg6AHeZJPSFsrLHoLplPSomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b="C/u+tYXa";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F85606A681
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 23:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F85606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=C/u+tYXa
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so407039eec.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 15:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796772811; x=1797377611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
        b=C/u+tYXaS+urA+ERQRqZIb5LSuqkyeJnlrmsaPINZ9oMWI/fID3Kxx/Ft1LzTdR0FV
         fx97Fmfsd4rRSWgIehB6aNaonWJah/op4dZzzPLdYD4O/DZuskejd5atavXq2GNxG57W
         S5f1igZLunS7V7T3/mbLVaohAJmg4IBNbgVkIyXPZTnKKjzh82aSAoCLaZ/Ycc/YxKuS
         /YsewJnvth3mcG2q3BaKP8U08uzc0YhQLhMjHfjfY4FerbVlRi11j0dAk3gRWpWC9L7A
         fwBrgR1hxlTtcmDu9qJwtmG4Pi8n4Bq8IXcVlF8YeVInrxloaRbsRBfeibv0u1D81cHd
         BpAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772811; x=1797377611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoOUlILAUAibFCJmGGISxYQ9jeFl3ynzmv9Him4IV/U=;
        b=1SPwNO/rjqzzeadGeD4zK6qQvkYQaoD/nkZsXZ3mUV4Z1hCRzaZrHWRIIcu+iBQcDP
         S1Xf0h9mgtPAGcqIwQO0HVBcdINmRMlqUPpQuYAifYvVmFLM279mMo9X8FJOAIN1uKHl
         rlLfixgG+ZNUVzPvZaVvqPli+4Zo+D2i/wyHRV7K/0oYnVT+UGmEuO2Alf+42BK+zW3o
         eqWeR+5FCs/kkz1LdpcZoESF8ghnWkhtVQ1bAcjZIUWsccyvgHhepqEdSzGwwcXYEv+4
         WGVNmiR87aTVIqqfEH/nA3avMjzBjEMLYJ/jP7dadqk0/H5tx39qithoT2dloe/7SNPk
         0KPA==
X-Gm-Message-State: AB4q+uG8VnoCx0bo1AUdxe3FKC3Ki1NCohlc9DgMo5Edk0sFh+xgN7je
	GgZmN8oe78qQNNzgAa+vpMywiiqjtChCEFu7JY6DZaRYAqVXK/eBn83SNpyz3k4A/Cw=
X-Gm-Gg: AZFdTZcPQsKomET9y36aBYMPbNAzsFFO2t/JaS7BdDFmVKXubWkdUuosVU3veuzUr+z
	12VTapGbibA+tsJVS8PYSOZlIKHszFeCwYUYaajVB4ug6Dxh4f1/WpPCT+sa6bXfQvPF21f548u
	ubRrVUA8H/AfPpZSzhJ3sRr6sesr1dnEAyKve/NEHSfIHR+rEYLqt6rlXxqp3yrehzPsdufkoG4
	u4zmywbmIT37wVchGn23jEjTmpNbpe/G9BvYmL23D2rtFEEYtVI6PZSJ42Ip3QftWUp85mlRBvi
	eLydL+74+ztDTbMFPqGoUVm+v4WH/6ctfqd10H8C2M15vSnbLCgMww/AZGsQcbg3wPBcdzvMCgO
	OUigJlzZYcC4Umh0liumF76dSlZU9Ty+PnhIO0gdKBqE6yrSaFU06m1TCOJRKQDspnvFtTkT/Qz
	dq4L+yCeGmgRp0HYW4VFSJ8o2r3YqIGltmOT/2/PFF3id7UmzNL79t8JeSfivC1xWbcCDzUhdVi
	8iBrv4AvyXuB4uMV+KwODj8DLGEDb5og2fHwC4sptJcW+EHM4GDsrKa3msQ7xr1ONBZ73C0S5AW
	kpzNi5dKtPRQCqwd8amjDSkC5nfaUGMlj61yYh/a6Z3HLi+CVnntfGAa7VDsE0U/L5cC
X-Received: by 2002:a05:7300:7315:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389bc5c2742mr1185713eec.30.1796772811262;
        Tue, 08 Dec 2026 15:33:31 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm1373286eec.6.2026.12.08.15.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:33:30 -0800 (PST)
From: Priya Bala Govindasamy <pgovind2@uci.edu>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	nm@ti.com,
	sboyd@kernel.org,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	ardalan@uci.edu,
	zhiyunq@cs.ucr.edu,
	dzueck@uci.edu,
	pgovind2@uci.edu
Subject: [PATCH v3 2/2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
Date: Tue,  8 Dec 2026 23:33:28 +0000
Message-Id: <20261208233328.213037-3-pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208233328.213037-1-pgovind2@uci.edu>
References: <20261208233328.213037-1-pgovind2@uci.edu>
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

`Driver::PData` is required to implement `ForeignOwnable`, but
currently is not required to implement `Send` and `Sync`. Driver
callbacks can obtain shared references to `PData` via Policy::data()
and these callbacks could occur concurrently on different threads.
Additionally, `PData` can be moved across threads through `init_callback`
and `exit_callback` which transfer ownership to and from the C cpufreq
core. Therefore, `PData`, a type which may not implement `Send` or `Sync`,
could be accessed from different threads.

This is a soundness issue and no known failure is currently
triggered by any in-tree users.

Fix this by requiring that `Driver::PData` implement `Send` and `Sync`.
Additionally, implement `Send` and `Sync` for `FreqTable` so that
the `PData` used in rcpufreq_dt can also be `Send` and `Sync`.

Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
Reported-by: Dylan Zueck <dzueck@uci.edu>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
 rust/kernel/cpufreq.rs | 10 +++++++---
 rust/kernel/opp.rs     |  9 +++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
index f31671129c98..2a65dafc5f23 100644
--- a/rust/kernel/cpufreq.rs
+++ b/rust/kernel/cpufreq.rs
@@ -746,9 +746,13 @@ pub trait Driver {
 
     /// Policy specific data.
     ///
-    /// Require that `PData` implements `ForeignOwnable`. We guarantee to never move the underlying
-    /// wrapped data structure.
-    type PData: ForeignOwnable;
+    /// Require that `PData` implements `ForeignOwnable` so that ownership can be transferred
+    /// to the C `cpufreq_policy`.
+    /// Require that `PData` implements `Send` and `Sync` because `PData` may be accessed
+    /// from multiple threads concurrently.
+    /// We guarantee to never move the underlying wrapped data structure while it is owned
+    /// by the C `cpufreq_policy`.
+    type PData: ForeignOwnable + Send + Sync;
 
     /// Driver's `init` callback.
     fn init(policy: &mut Policy) -> Result<Self::PData>;
diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
index 62e44676125d..5d35a3433d1a 100644
--- a/rust/kernel/opp.rs
+++ b/rust/kernel/opp.rs
@@ -35,6 +35,15 @@ pub struct FreqTable {
         ptr: *mut bindings::cpufreq_frequency_table,
     }
 
+    // SAFETY: `FreqTable` owns the allocation referenced by `ptr`. The allocation
+    // may be freed from any thread.
+    // `dev` is an `ARef<Device>`, which is `Send`.
+    unsafe impl Send for FreqTable {}
+
+    // SAFETY: The allocation referenced by `ptr` remains alive while `FreqTable` is borrowed.
+    // `dev` is `Sync`. Safe access to shared references of `FreqTable` does not permit writes.
+    unsafe impl Sync for FreqTable {}
+
     impl FreqTable {
         /// Creates a new instance of [`FreqTable`] from [`Table`].
         pub(crate) fn new(table: &Table) -> Result<Self> {
-- 
2.34.1

