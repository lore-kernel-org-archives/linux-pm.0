Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798327793;
	b=eYPalP3sxH9JsvnyzscU3mxzICvRTbpi8sKBxdHyHALmShOS5WKFMXqcbpWrR09ZhZXO
	 NumKil5oMfeDuOv367/Iq8euoBfx1GOq0/6DVRsDSXhrg5ELkiRUIX7wPrpQjDt9gUMBm
	 QytMxmh1JGDo4ZTyX9pCQFq8SEAe3sJ0wLFD7JQl2uVtWjI57hK2CMTLF/AL/mynSb+2K
	 u0InWA6QZendpqxN9jQcVxTvGiyB7SZNKymNI4NNPLcHgSAGgbyxlFWWmo9JULkIf8dzH
	 za62UvtMM1SHC4zi2VRInncKpVdluHqnM95mWkiPCOjVt2hHqzHL0Dvp+BROcJ44RzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mPDAaDoj62KgRg881sfnOC+2wr/cqbTN03wCOWR7T8k=;
	b=sywoczNGH4lAI43qbNlv/9OECjBg5aG9eJONfN9dhPJc48vnN+tXqxjea3YlGG0kDAGC
	 zKgheH/K+EbP4lrWFCH7p92x4UXaefPgstF8Y5Faszcv7FlTh0JttTQH9Sil7bf10D344
	 jzduBF0eaIjP54K1RVdNimuts9EBccyw77Z3f3sLHEk1QQLdQwaDITaXq7bFNgojX4+TL
	 qtgAsrJgNnqlxPvdBqcrrG65Isy8GUCfdUJLZpyf8cCOSyOh0P5npb0m/ZWZWLIOGhicT
	 hzHsDeICv4MUvcjt5XTyCenhx+ODK0xBpuHzLmqmSDNboTt0XgrXMpMl6AL3s7d5yNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtecDBLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C94D606A31A;
	Sat, 26 Dec 2026 23:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtecDBLm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798327792;
	b=ZSk3vWz5DWAnKrGogmQ9i4PIdF4DJ61agQP7xIgWycQrBAh065dAfpu+KbaEQ2fYnVC7
	 yO86WFu0vdEiVoYxzvglNejALK38s0uyjsb40MogfBnSmZun5Kcuu/5/louPrJAF07GDc
	 IZE9hWNZjapSZqOyvSxpUpcrrUWlxaOo3hV4aXBhimR1Rej9iBP15S3EjKxsQc+V6wfNs
	 6VIIs9C1OeMXKK2/ZVD6N117XH7nPG/kkdxPvFBI+EXb89VBnGDy4e0LPGb2jxzPJ+PDD
	 Wxnz68eliGk+z3CCL9M+boL7yRNyRNV8GqjhKpDIHVzY1c15jhNRn9h58gIKTaxjR4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798327792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mPDAaDoj62KgRg881sfnOC+2wr/cqbTN03wCOWR7T8k=;
	b=sQ0g61+GhaNAz4wfu+gebifS7Y2D1+p5tjoKHeiXoWlSWyCVZzgWFlufudWydPocfIBp
	 PQREc6eD6iI+AvMhmCNAJHfcEdCFaJkpQrhENSCqbd/mdzmbmdqvZJ30mCvVWq4qIkQgi
	 i8T9ujHJtGrjgHNKbsVyRw5InFCl7QMWNKyhHohvN+gvPDUi8t/Tj9opSFyIJfsxdjb2U
	 VWcQiK+sPDDspcrbfmwobmjymyc2n11E+XPKVkY1lsJPa/eDs6ZKVsIzWUVtq0EPdp/ZG
	 CjQIXcK2GR4J7lpVkU3ib9L0+P5UsI9b6k15Tb5p9FpSJTykEsyiRxAScptQ2enlF5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 266891F000D9;
	Sat, 26 Dec 2026 23:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327792;
	bh=mPDAaDoj62KgRg881sfnOC+2wr/cqbTN03wCOWR7T8k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WtecDBLmkhe0yEEcm9+bLyxjBOv85PAlDGFZ38hjuEnaQ00DCl9GDCC4imz7fnCRU
	 BbY7ZrbPkV0UaY+tH5IetbL7KlcYp7GAKFcKoROVj0lDTMx+FPJrLOO1SxpwH91Sne
	 DpVRfO83NJWpSzQLHUd6KNK5yrFfAilKD2b6V0Km+WGD396PRduKnF+d1RqTDePF4K
	 bUuYdUxDx6IJ8N4vOw5j0LxLwj1ZwiAbaNA+obVNVHEzeeuxjSFevEbljCJxXykBnm
	 tclHV/KfsbyOetVig9Y+rDjU7a3W9MilB1ydEHgAsvmPaHTw1dPAzrbfp5yilKKlGT
	 wv31QhdBdEO8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79A6857EA1;
	Sat, 26 Dec 2026 23:29:50 +0000 (UTC)
From: Juha Jeon via B4 Relay <devnull+jjuha.vt.edu@kernel.org>
Date: Sat, 26 Dec 2026 23:28:51 +0000
Subject: [PATCH] rust: opp: tie the lifetime of OPP to its Table to fix a
 use-after-free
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
Message-Id: <20261226-opp-table-lifetime-v1-1-74241890638e@vt.edu>
X-B4-Tracking: v=1; b=H4sIALJNMGsC/yXMQQ6CMBBG4auQWTsJTAKKVzEuCv2rQxCathATw
 t0tsvwW720UERSR7sVGAatGnaeM6lJQ/zbTC6w2m6SUphJpePaek+lG8KgOST9g61rYurzenAj
 l0Ac4/f6nj+fpuHQD+nScaN9/jtLxKHYAAAA=
X-Change-ID: 20261226-opp-table-lifetime-df9ed5078f22
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, linux-pm@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, stable@vger.kernel.org, 
 Jaemyung Lee <jaemyung.lee@samsung.com>, Juha Jeon <jjuha@vt.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798327790; l=15586;
 i=jjuha@vt.edu; s=mir6; h=from:subject:message-id;
 bh=JXo94yodVTbMZPRhtx5vSORDvFKvmZPlESBJwRCM5Xg=;
 b=nY9oKOtItIArKpvXk6xFmBH2vM8gP6k6XodbzWR2iz8DIvp2PzTJRmSjPtFTZxuxF0tK8VjFS
 KpMZKML+/vrCF+KJGyAzwBG1D11EpnqMeWNR4Us+JfSg3pZrifPIrme
X-Developer-Key: i=jjuha@vt.edu; a=ed25519;
 pk=+Su1nHA9TVNSDwJn1gukeF/8lCMOto+hEOEZR8XHrvU=
X-Endpoint-Received: by B4 Relay for jjuha@vt.edu/mir6 with auth_id=1882
X-Original-From: Juha Jeon <jjuha@vt.edu>
Reply-To: jjuha@vt.edu
Content-Transfer-Encoding: 7bit

From: Juha Jeon <jjuha@vt.edu>

The lookup functions of Table return an ARef<OPP>. Its reference keeps
the OPP, but not the OPP table. The C code reads the table through
opp->opp_table in freq(), power() and required_pstate(), and when the
reference is dropped. So, an ARef<OPP> that outlives the last reference
to its table leads to a use-after-free. A C caller has to put the OPP
before the table goes away, but the Rust API does not say or enforce
this. Safe Rust code can get there. So, the abstraction is unsound and
the SAFETY comments on these calls are wrong, because a reference to
the OPP is not enough.

Add a lifetime to OPP for the time its table stays valid. The lookup
functions return an OPP that borrows the Table, so the Table cannot be
dropped first. Update the SAFETY comments to match.

The lifetime is not enough when the device is in a second OPP table or
when set_opp() gets an OPP of another table, and safe code can still do
the latter. A FIXME names both cases.

Giving each OPP a reference to its table in the C code would create a
reference cycle, because the table holds a reference to current_opp
until the table itself is released.

No in-tree driver looks up an OPP today. In a test, a module with no
unsafe code drops the Token and the Table and then calls freq() on the
OPP. On mainline after v7.4 (x86_64 QEMU, KASAN), the OPP core warns
that the freed table still has an OPP, and then KASAN reports the read.

  WARNING: drivers/opp/core.c:1727 at dev_pm_opp_put_opp_table+0x42c/0x440
  [...]
  BUG: KASAN: slab-use-after-free in dev_pm_opp_get_freq_indexed+0xe0/0xf0
  Read of size 4
  Call Trace:
   dev_pm_opp_get_freq_indexed+0xe0/0xf0
   [...]
   pci_device_probe+0x379/0x740

With this change, the module does not compile.

For 7.4 and older, the config_clks() part has to be adapted. Its
callback took a plain &OPP before commit 5337bcb955a9 ("rust: opp:
Handle NULL OPP in `config_clks` callback").

Claude Opus 5.6 was used to help find the suspected bug and to write the
fix and this message. A KASAN run confirmed the bug.

Fixes: d52c7e868fbc ("rust: opp: Add abstractions for the OPP table")
Cc: stable@vger.kernel.org # see patch description, needs adjustments for <= 7.4
Signed-off-by: Juha Jeon <jjuha@vt.edu>
---
The fix could instead be an owned type that holds a reference to the
Table next to the OPP. A driver could then keep an OPP without borrowing
the Table, but it needs a new type, and OPP could no longer be
AlwaysRefCounted. The UFS driver RFC from September [1] looks up an OPP
and moves the Table while the OPP is alive. With this patch it has to
drop the OPP first, with the owned type it needs no change. I can send
the other version instead if you prefer it.

Two cases stay open, and both give KASAN reports with and without this
patch. In the first, set_opp() accepts an OPP of another table, and the
OPP core keeps it as current_opp after that table is gone. In the
second, set_sharing_cpus() puts a CPU device in a second table, and a
lookup through the first Table then returns an OPP of the second one.
Its test needs the unsafe cpu::from_cpu(). I can look at them
separately.

This is not the duplicate OPP problem from [2]. There the OPP itself is
freed, here its table.

Tested on mainline a79543c10b20 from Dec 24 (x86_64 QEMU, KASAN). The
control drops the OPP before the Table. Boots with a KASAN report:

                               mainline   with this patch
    test                       5 of 5     does not compile
    control                    0 of 5     0 of 5
    OPP of another table       5 of 5     5 of 5
      its control              0 of 5     0 of 5
    CPU device in two tables   5 of 5     5 of 5
      its control              0 of 5     0 of 5

The control ran 2,000 iterations per boot, the controls of the open
cases 20. The tests stop at their first iteration. All in-tree users
build with this patch. It applies with or without my pending fix for the
required device [3]. The maintainers get the test modules in a separate
message, and I can send them to others who want to run them.

[1] https://lore.kernel.org/all/20260912-rufs-private-v1-1-716db733e655@samsung.com/
[2] https://lore.kernel.org/all/CAESH5oc_rVt6LBOiY1-C-06B2=h54zVCX7KP1-mSeWGD=a91QQ@mail.gmail.com/
[3] https://lore.kernel.org/all/20261222-opp-required-dev-v2-1-87a7b33583d4@vt.edu/
---
 rust/kernel/opp.rs | 77 ++++++++++++++++++++++++++++++++++--------------------
 1 file changed, 48 insertions(+), 29 deletions(-)

diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
index 95f47ed74b..f2dde3aaba 100644
--- a/rust/kernel/opp.rs
+++ b/rust/kernel/opp.rs
@@ -274,7 +274,7 @@ fn freq(&self) -> Hertz {
 /// use kernel::opp::{OPP, SearchType, Table};
 /// use kernel::sync::aref::ARef;
 ///
-/// fn find_opp(table: &Table, freq: Hertz) -> Result<ARef<OPP>> {
+/// fn find_opp(table: &Table, freq: Hertz) -> Result<ARef<OPP<'_>>> {
 ///     let opp = table.opp_from_freq(freq, Some(true), None, SearchType::Exact)?;
 ///
 ///     pr_info!("OPP frequency is: {:?}\n", opp.freq(None));
@@ -309,7 +309,7 @@ pub trait ConfigOps {
     fn config_clks(
         _dev: &Device,
         _table: &Table,
-        _opp: Option<&OPP>,
+        _opp: Option<&OPP<'_>>,
         _freq: Option<Hertz>,
         _scaling_down: bool,
     ) -> Result {
@@ -320,8 +320,8 @@ fn config_clks(
     #[inline]
     fn config_regulators(
         _dev: &Device,
-        _opp_old: &OPP,
-        _opp_new: &OPP,
+        _opp_old: &OPP<'_>,
+        _opp_new: &OPP<'_>,
         _data: *mut *mut bindings::regulator,
         _count: u32,
     ) -> Result {
@@ -544,7 +544,7 @@ extern "C" fn config_clks(
             let opp = if opp.is_null() {
                 None
             } else {
-                // SAFETY: 'opp' is non-null and guaranteed by the C code to be valid.
+                // SAFETY: 'opp' is non-null. The C code guarantees that it and its table are valid.
                 Some(unsafe { OPP::from_raw_opp(opp)? })
             };
             // SAFETY: The OPP core passes either NULL (`dev_pm_opp_set_opp()`) or a pointer to
@@ -577,9 +577,10 @@ extern "C" fn config_regulators(
             let dev = unsafe { Device::get_device(dev) };
             T::config_regulators(
                 &dev,
-                // SAFETY: 'old_opp' is guaranteed by the C code to be valid.
+                // SAFETY: 'old_opp' and its table are guaranteed by the C code to be valid. See the
+                // FIXME at [`OPP`] for the case where the table is not.
                 unsafe { OPP::from_raw_opp(old_opp)? },
-                // SAFETY: 'new_opp' is guaranteed by the C code to be valid.
+                // SAFETY: 'new_opp' and its table are guaranteed by the C code to be valid.
                 unsafe { OPP::from_raw_opp(new_opp)? },
                 regulators,
                 count,
@@ -863,7 +864,7 @@ pub fn set_rate(&self, freq: Hertz) -> Result {
 
     /// Configures device with [`OPP`].
     #[inline]
-    pub fn set_opp(&self, opp: &OPP) -> Result {
+    pub fn set_opp(&self, opp: &OPP<'_>) -> Result {
         // SAFETY: The requirements are satisfied by the existence of [`Device`] and its safety
         // requirements.
         to_result(unsafe { bindings::dev_pm_opp_set_opp(self.dev.as_raw(), opp.as_raw()) })
@@ -876,7 +877,7 @@ pub fn opp_from_freq(
         available: Option<bool>,
         index: Option<u32>,
         stype: SearchType,
-    ) -> Result<ARef<OPP>> {
+    ) -> Result<ARef<OPP<'_>>> {
         let raw_dev = self.dev.as_raw();
         let index = index.unwrap_or(0);
         let mut rate = freq.into();
@@ -910,12 +911,14 @@ pub fn opp_from_freq(
             },
         })?;
 
-        // SAFETY: The `ptr` is guaranteed by the C code to be valid.
+        // SAFETY: The `ptr` is guaranteed by the C code to be valid. The C code finds the table by
+        // device, and that is the table that `self` holds. See the FIXME at [`OPP`] for the case
+        // where it is not.
         unsafe { OPP::from_raw_opp_owned(ptr) }
     }
 
     /// Finds [`OPP`] based on level.
-    pub fn opp_from_level(&self, mut level: u32, stype: SearchType) -> Result<ARef<OPP>> {
+    pub fn opp_from_level(&self, mut level: u32, stype: SearchType) -> Result<ARef<OPP<'_>>> {
         let raw_dev = self.dev.as_raw();
 
         let ptr = from_err_ptr(match stype {
@@ -936,12 +939,14 @@ pub fn opp_from_level(&self, mut level: u32, stype: SearchType) -> Result<ARef<O
             },
         })?;
 
-        // SAFETY: The `ptr` is guaranteed by the C code to be valid.
+        // SAFETY: The `ptr` is guaranteed by the C code to be valid. The C code finds the table by
+        // device, and that is the table that `self` holds. See the FIXME at [`OPP`] for the case
+        // where it is not.
         unsafe { OPP::from_raw_opp_owned(ptr) }
     }
 
     /// Finds [`OPP`] based on bandwidth.
-    pub fn opp_from_bw(&self, mut bw: u32, index: i32, stype: SearchType) -> Result<ARef<OPP>> {
+    pub fn opp_from_bw(&self, mut bw: u32, index: i32, stype: SearchType) -> Result<ARef<OPP<'_>>> {
         let raw_dev = self.dev.as_raw();
 
         let ptr = from_err_ptr(match stype {
@@ -961,7 +966,9 @@ pub fn opp_from_bw(&self, mut bw: u32, index: i32, stype: SearchType) -> Result<
             },
         })?;
 
-        // SAFETY: The `ptr` is guaranteed by the C code to be valid.
+        // SAFETY: The `ptr` is guaranteed by the C code to be valid. The C code finds the table by
+        // device, and that is the table that `self` holds. See the FIXME at [`OPP`] for the case
+        // where it is not.
         unsafe { OPP::from_raw_opp_owned(ptr) }
     }
 
@@ -1040,6 +1047,10 @@ fn drop(&mut self) {
 ///
 /// A reference to the [`OPP`], &[`OPP`], isn't refcounted by the Rust code.
 ///
+/// The OPP holds no reference to its OPP table, but the C code reads the table through the OPP. So,
+/// the table that the [`OPP`] belongs to is valid for `'a`. This relies on two conditions. The
+/// device is in no other OPP table, and [`Table::set_opp`] only gets an [`OPP`] of its own table.
+///
 /// # Examples
 ///
 /// The following example demonstrates how to get [`OPP`] corresponding to a frequency value and
@@ -1060,18 +1071,23 @@ fn drop(&mut self) {
 ///     table.set_opp(&opp)
 /// }
 /// ```
+//
+// FIXME: Nothing enforces the two conditions of the last invariant. [`Table::set_sharing_cpus`] can
+// add a CPU device to a second table, and the lookup functions of the first one can then return an
+// [`OPP`] of the second one. And [`Table::set_opp`] accepts an [`OPP`] of another table, and the C
+// code keeps it after that table is gone.
 #[repr(transparent)]
-pub struct OPP(Opaque<bindings::dev_pm_opp>);
+pub struct OPP<'a>(Opaque<bindings::dev_pm_opp>, PhantomData<&'a Table>);
 
 /// SAFETY: It is okay to send the ownership of [`OPP`] across thread boundaries.
-unsafe impl Send for OPP {}
+unsafe impl Send for OPP<'_> {}
 
 /// SAFETY: It is okay to access [`OPP`] through shared references from other threads because we're
 /// either accessing properties that don't change or that are properly synchronised by C code.
-unsafe impl Sync for OPP {}
+unsafe impl Sync for OPP<'_> {}
 
 /// SAFETY: The type invariants guarantee that [`OPP`] is always refcounted.
-unsafe impl AlwaysRefCounted for OPP {
+unsafe impl AlwaysRefCounted for OPP<'_> {
     #[inline]
     fn inc_ref(&self) {
         // SAFETY: The existence of a shared reference means that the refcount is nonzero.
@@ -1080,12 +1096,13 @@ fn inc_ref(&self) {
 
     #[inline]
     unsafe fn dec_ref(obj: ptr::NonNull<Self>) {
-        // SAFETY: The safety requirements guarantee that the refcount is nonzero.
+        // SAFETY: The safety requirements guarantee that the refcount is nonzero. The table is
+        // valid by the type invariants.
         unsafe { bindings::dev_pm_opp_put(obj.cast().as_ptr()) }
     }
 }
 
-impl OPP {
+impl<'a> OPP<'a> {
     /// Creates an owned reference to a [`OPP`] from a valid pointer.
     ///
     /// The refcount is incremented by the C code and will be decremented by `dec_ref` when the
@@ -1096,7 +1113,8 @@ impl OPP {
     /// The caller must ensure that `ptr` is valid and the refcount of the [`OPP`] is incremented.
     /// The caller must also ensure that it doesn't explicitly drop the refcount of the [`OPP`], as
     /// the returned [`ARef`] object takes over the refcount increment on the underlying object and
-    /// the same will be dropped along with it.
+    /// the same will be dropped along with it. The table of the [`OPP`] must remain valid for the
+    /// duration of `'a`.
     pub unsafe fn from_raw_opp_owned(ptr: *mut bindings::dev_pm_opp) -> Result<ARef<Self>> {
         let ptr = ptr::NonNull::new(ptr).ok_or(ENODEV)?;
 
@@ -1113,9 +1131,10 @@ pub unsafe fn from_raw_opp_owned(ptr: *mut bindings::dev_pm_opp) -> Result<ARef<
     ///
     /// # Safety
     ///
-    /// The caller must ensure that `ptr` is valid and remains valid for the duration of `'a`.
+    /// The caller must ensure that `ptr` and the table of the [`OPP`] are valid and remain valid
+    /// for the duration of `'a`.
     #[inline]
-    pub unsafe fn from_raw_opp<'a>(ptr: *mut bindings::dev_pm_opp) -> Result<&'a Self> {
+    pub unsafe fn from_raw_opp(ptr: *mut bindings::dev_pm_opp) -> Result<&'a Self> {
         // SAFETY: The caller guarantees that the pointer is not dangling and stays valid for the
         // duration of 'a. The cast is okay because [`OPP`] is `repr(transparent)`.
         Ok(unsafe { &*ptr.cast() })
@@ -1131,8 +1150,8 @@ fn as_raw(&self) -> *mut bindings::dev_pm_opp {
     pub fn freq(&self, index: Option<u32>) -> Hertz {
         let index = index.unwrap_or(0);
 
-        // SAFETY: By the type invariants, we know that `self` owns a reference, so it is safe to
-        // use it.
+        // SAFETY: By the type invariants, we know that `self` owns a reference and that its table
+        // is valid, so it is safe to use it.
         Hertz(unsafe { bindings::dev_pm_opp_get_freq_indexed(self.as_raw(), index) })
     }
 
@@ -1155,16 +1174,16 @@ pub fn level(&self) -> u32 {
     /// Returns the power of an [`OPP`].
     #[inline]
     pub fn power(&self) -> MicroWatt {
-        // SAFETY: By the type invariants, we know that `self` owns a reference, so it is safe to
-        // use it.
+        // SAFETY: By the type invariants, we know that `self` owns a reference and that its table
+        // is valid, so it is safe to use it.
         MicroWatt(unsafe { bindings::dev_pm_opp_get_power(self.as_raw()) })
     }
 
     /// Returns the required pstate of an [`OPP`].
     #[inline]
     pub fn required_pstate(&self, index: u32) -> u32 {
-        // SAFETY: By the type invariants, we know that `self` owns a reference, so it is safe to
-        // use it.
+        // SAFETY: By the type invariants, we know that `self` owns a reference and that its table
+        // is valid, so it is safe to use it.
         unsafe { bindings::dev_pm_opp_get_required_pstate(self.as_raw(), index) }
     }
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-opp-table-lifetime-df9ed5078f22

Best regards,
--  
Juha Jeon <jjuha@vt.edu>


