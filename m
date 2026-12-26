Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302729;
	b=DT9o6ZABf307T9OxdEAdTE6q5PCCkLpaXIhiiMinh4QrdmFuhyUKaCQ8mE3z00e/pBnj
	 aOhForXvGJJRqWmj8yEAPaq+4nyNAnKw3sQU2vtT6Fkqh8HIMV7Ek4kIX+Dg9NOUfIaG9
	 cghLDEUALhYy6lFUrFleC+WfinNru+ge4W1MrbNmpgkJKSPy/mEEO+FfbgRWVpcfJEwQ4
	 L/avqVNuVxA5bUmUsP9XDpcMLGWWO0GEVdA975xWa/C4JUwAsbADsc1EfHWwyFWGCaLfu
	 s3npJEvBy7tf72ITHL84xuT7zxAr6PV/jOH4jouFH82jVY5pM0xmPrlLjnoY9ZpAINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v5k9fZu1PxhzD4PSr3t3pzUcHMUlZjIS4/Oi/O3iJjw=;
	b=CTUf1k3HXWEXSepT+S/94LYe4M+nq5ZjOZInsWt8O4qgcNToVEV5Mj07x185EH1KTb98
	 doxR3JSSOZn8/90rP9j3BT5/iPTyR6RT8/WoPFfjadOUlYIpRRnF6MvoMheYRPV7HKwUy
	 eqfp4UGHk2Cw7IaptqHAn5AY4DVPDR5luJilt9/MZCZKj6GDJHR3Xk9SK4ADX7h0GY90J
	 6Xa+Vgz3AoGV5aRx8tnRn8ylM6Lhze39hZGnTdu3uaazk4yq41WXOIy+Fp/YCddVDiZnL
	 m753EFiNhCnAjxaTVQwC07hjymD9FN37cP4NkwT8Msv211uyCt7yUO7Fw2Dg+CA0fxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xhYuyfOF;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1CC606A320
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 16:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xhYuyfOF
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95460a4e78cso504613285a.0
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302728; x=1798907528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v5k9fZu1PxhzD4PSr3t3pzUcHMUlZjIS4/Oi/O3iJjw=;
        b=xhYuyfOFR9J8yQ2LHsAs+oY/xgEgWRNYhUHeFkuJFFhhOli7sVcMxGQi9IDhvy8NeE
         EQJvj8r2Y1WmoQlGRPdUeqGf/1fNqGK6vdtaKh9I2A2a7VqX82xaiT310r4TJMMPiJ2/
         ijdhmqXwcDs7SJwDXd6+ZLphIOW98rsM5amJZNzF+xV8XVcwtGIEXKY5d424hDx4CTma
         +2j2Jn6/26mussEV/J0uY28CXysSOG9Rd1p9qJNWKv5U6DFYnsBvBxZ3Ozu7U+Ou0xTB
         UOC3luzsn8qlPk2H3uUl4xBC4GAsqSt1GqwPvaXRJE1/W8fCN0NaTdxKvf3ZybwUqMpN
         S6Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302728; x=1798907528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v5k9fZu1PxhzD4PSr3t3pzUcHMUlZjIS4/Oi/O3iJjw=;
        b=wWUzDk1Dr1eOax/hwixsR7CZuq5IfESxNiWWH+QWh5OPpEfzdTk3T4KWZOUGEfOC9b
         qVaaNYjJ4bZqkJ7wkwGct0M3fu5lskwgOEZRnRwc2OBZrNkbXtVU2K/zHYrrbTjAgImk
         bkPOQ9/b51iV+Z54q6mGQ32I8S0bM/paUuQBftYCOq9kvGY9nURDolG6mfWeOAYGCnUI
         2c4G8qcEjiwlHHzxHMae1un+s4Vq76/xD5g2BruhUU1Fdm/fEsjtWlzvWDlXmDJvRmxf
         vVs/ScFfQ+jxctkd6a04Jhm7plsdZKuz8m9zvuMJftBD7RcxTmD9S+Pa8QsMWSV7gfLd
         NSdw==
X-Forwarded-Encrypted: i=1; AL+hErGL/85X4+75JHXE7bSrJUO9g0azuw/5473+R0GQxYNd/6w3ndbU84peXe10kf/91emvxfamRzMeEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPDG0AaE92ayJ9CaOOqjKzZFpsV00dFlvW/7M6JKDNR49zTffG
	kZ+6vlKTYltdre/32mM60vdwIBu+f4pAOh2qzAIQTjdHy6JUEo6RZ+3m
X-Gm-Gg: AZFdTZdkqpS3Oo3ELNcy72v7DpeJ2nGgJ7DYnPj51fqMRa+FIH8ODZWfhd9VI8uD4Rl
	9NojrBpPYd3O+irU4Bbyr64QcuqdJEy5AU2edYLsWk9am09xsPkO0C/CkFSU5Y0X24/FYIRcLio
	S3gw6v2Wlg/HiskNuezuvQ+prp+jA7anks/Ui/frvR3QwQGoKSqwuQwHmxYvM2FA1z4SYTlbB60
	+0fwGKXaXO51/5Q8bO9OjObrakdNd4+XzcQvqsAq6HR5V6vsphILjPcghSgFlqnQY8NiqU6mduk
	siDqydmqzINVZ67O0pmvtjsRS8wzpz6HJ3DYx9IZI0xS9izB3q8Wc6PShF+ZbdAz4LTst9+/ZFG
	kTnsOYEcScdm7PhDSoCODiZARif6mNYsy+hE1qESkEJMehRrl6FDcE0/snnXWH//0x7exLaBf8C
	Zl4Jznt68iTRntuO61d181AO378TrGvgMR92+ovofQyO2JEE5MtNvmsmBBjnmTFytRbcm4a2Mip
	n+vTc2VpFTRIdiWmgdKPXttv/686C84bWbeGSXPoyMEPYS6t3Dku57vQTosZBLrB9pUA8KsmgBv
	48JUcEpHpyUEyd0o0Do2DJML5oVlgBHVRmmcCro9IaYIQ1WUwIgGLcPypoUGhovKiVpnYuY=
X-Received: by 2002:a05:620a:29d3:b0:94d:319e:8738 with SMTP id af79cd13be357-9562b83dc6cmr2687388885a.30.1798302727475;
        Sat, 26 Dec 2026 08:32:07 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95246e95293sm1730038885a.12.2026.12.26.08.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:32:07 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	ojeda@kernel.org,
	nm@ti.com,
	sboyd@kernel.org
Cc: boqun@kernel.org,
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
	linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: cpufreq: replace TableIndex with TableEntry
Date: Sat, 26 Dec 2026 11:31:21 -0500
Message-ID: <20261226163121.3406766-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

TableIndex represents an index into a specific frequency table.
Although the C code guarantees that the index passed to driver
callbacks is valid for the policy's frequency table, TableIndex
is not associated with that table.

Consequently, safe Rust code can pass a TableIndex obtained from
one table to the freq(), flags() and data() methods of another
table, resulting in out-of-bounds reads and undefined behavior.

Replace TableIndex with TableEntry, which contains a copy of the
selected entry and its index. Construct TableEntry directly in
the driver callbacks using the policy's frequency table, taking
advantage of the existing guarantees provided by the C code
and preserving constant-time access.

For arbitrary table lookups, introduce Table::entry(), which
checks the index by traversing the table without going past
the CPUFREQ_TABLE_END marker.

Document and enforce the table termination invariant and update
the existing driver and documentation examples accordingly.

Fixes: 2207856ff0bc ("rust: cpufreq: Add initial abstractions for cpufreq framework")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 drivers/cpufreq/rcpufreq_dt.rs |   8 +-
 rust/kernel/cpufreq.rs         | 186 +++++++++++++++++++--------------
 rust/kernel/opp.rs             |   3 +-
 3 files changed, 114 insertions(+), 83 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b7a1e7..3af62319e28b 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -44,7 +44,7 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
 /// Represents the cpufreq dt device.
 struct CPUFreqDTDevice {
     opp_table: opp::Table,
-    freq_table: opp::FreqTable,
+    _freq_table: opp::FreqTable,
     _mask: CpumaskVar,
     _token: Option<opp::ConfigToken>,
     _clk: Clk,
@@ -145,7 +145,7 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
         Ok(Arc::new(
             CPUFreqDTDevice {
                 opp_table,
-                freq_table,
+                _freq_table: freq_table,
                 _mask: mask,
                 _token: token,
                 _clk: clk,
@@ -177,12 +177,12 @@ fn verify(data: &mut cpufreq::PolicyData) -> Result {
         data.generic_verify()
     }
 
-    fn target_index(policy: &mut cpufreq::Policy, index: cpufreq::TableIndex) -> Result {
+    fn target_index(policy: &mut cpufreq::Policy, entry: cpufreq::TableEntry) -> Result {
         let Some(data) = policy.data::<Self::PData>() else {
             return Err(ENOENT);
         };
 
-        let freq = data.freq_table.freq(index)?;
+        let freq = entry.freq()?;
         data.opp_table.set_rate(freq)
     }
 
diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
index f31671129c98..6452893b3a89 100644
--- a/rust/kernel/cpufreq.rs
+++ b/rust/kernel/cpufreq.rs
@@ -169,33 +169,56 @@ pub fn generic_verify(&self) -> Result {
     }
 }
 
-/// The frequency table index.
-///
-/// Represents index with a frequency table.
-///
-/// # Invariants
-///
-/// The index must correspond to a valid entry in the [`Table`] it is used for.
-#[derive(Copy, Clone, PartialEq, Eq, Debug)]
-pub struct TableIndex(usize);
+/// A copy of a frequency table entry and its index.
+#[derive(Copy, Clone, Debug)]
+pub struct TableEntry {
+    index: usize,
+    frequency: u32,
+    flags: u32,
+    driver_data: u32,
+}
 
-impl TableIndex {
-    /// Creates an instance of [`TableIndex`].
+impl TableEntry {
+    /// Creates a copy of an entry in a frequency table.
     ///
     /// # Safety
     ///
-    /// The caller must ensure that `index` correspond to a valid entry in the [`Table`] it is used
-    /// for.
-    pub unsafe fn new(index: usize) -> Self {
-        // INVARIANT: The caller ensures that `index` correspond to a valid entry in the [`Table`].
-        Self(index)
+    /// The caller must ensure that `table.add(index)` points to an initialized entry
+    /// valid for reading.
+    unsafe fn from_raw(table: *const bindings::cpufreq_frequency_table, index: usize) -> Self {
+        // SAFETY: Guaranteed by the safety requirements of this function.
+        let entry = unsafe { table.add(index).read() };
+
+        Self {
+            index,
+            frequency: entry.frequency,
+            flags: entry.flags,
+            driver_data: entry.driver_data,
+        }
+    }
+
+    /// Returns the index of the entry in its original table.
+    #[inline]
+    pub fn index(&self) -> usize {
+        self.index
+    }
+
+    /// Returns the frequency of the entry.
+    #[inline]
+    pub fn freq(&self) -> Result<Hertz> {
+        Ok(Hertz::from_khz(self.frequency.try_into()?))
     }
-}
 
-impl From<TableIndex> for usize {
+    /// Returns the flags of the entry.
     #[inline]
-    fn from(index: TableIndex) -> Self {
-        index.0
+    pub fn flags(&self) -> u32 {
+        self.flags
+    }
+
+    /// Returns the driver data of the entry.
+    #[inline]
+    pub fn data(&self) -> u32 {
+        self.driver_data
     }
 }
 
@@ -205,27 +228,26 @@ fn from(index: TableIndex) -> Self {
 ///
 /// # Invariants
 ///
-/// A [`Table`] instance always corresponds to a valid C `struct cpufreq_frequency_table`.
+/// A [`Table`] instance always corresponds to a valid, initialized array of C
+/// `struct cpufreq_frequency_table` entries terminated by `CPUFREQ_TABLE_END`.
 ///
-/// The callers must ensure that the `struct cpufreq_frequency_table` is valid for access and
-/// remains valid for the lifetime of the returned reference.
+/// The array remains valid for reading for the lifetime of the reference.
 ///
 /// # Examples
 ///
 /// The following example demonstrates how to read a frequency value from [`Table`].
 ///
 /// ```
-/// use kernel::cpufreq::{Policy, TableIndex};
+/// use kernel::cpufreq::Policy;
 ///
 /// fn show_freq(policy: &Policy) -> Result {
 ///     let table = policy.freq_table()?;
 ///
-///     // SAFETY: Index is a valid entry in the table.
-///     let index = unsafe { TableIndex::new(0) };
+///     let entry = table.entry(0)?;
 ///
-///     pr_info!("The frequency at index 0 is: {:?}\n", table.freq(index)?);
-///     pr_info!("The flags at index 0 is: {}\n", table.flags(index));
-///     pr_info!("The data at index 0 is: {}\n", table.data(index));
+///     pr_info!("The frequency at index 0 is: {:?}\n", entry.freq()?);
+///     pr_info!("The flags at index 0 is: {}\n", entry.flags());
+///     pr_info!("The data at index 0 is: {}\n", entry.data());
 ///     Ok(())
 /// }
 /// ```
@@ -237,14 +259,14 @@ impl Table {
     ///
     /// # Safety
     ///
-    /// The caller must ensure that `ptr` is valid for reading and remains valid for the lifetime
+    /// The caller must ensure that `ptr` points to a valid, initialized frequency table
+    /// terminated by `CPUFREQ_TABLE_END`, which remains valid for reading for the lifetime
     /// of the returned reference.
     #[inline]
     pub unsafe fn from_raw<'a>(ptr: *const bindings::cpufreq_frequency_table) -> &'a Self {
         // SAFETY: Guaranteed by the safety requirements of the function.
         //
-        // INVARIANT: The caller ensures that `ptr` is valid for reading and remains valid for the
-        // lifetime of the returned reference.
+        // INVARIANT: Guaranteed by the safety requirements of the function.
         unsafe { &*ptr.cast() }
     }
 
@@ -255,34 +277,38 @@ pub fn as_raw(&self) -> *mut bindings::cpufreq_frequency_table {
         this.cast_mut().cast()
     }
 
-    /// Returns frequency at `index` in the [`Table`].
-    #[inline]
-    pub fn freq(&self, index: TableIndex) -> Result<Hertz> {
-        // SAFETY: By the type invariant, the pointer stored in `self` is valid and `index` is
-        // guaranteed to be valid by its safety requirements.
-        Ok(Hertz::from_khz(unsafe {
-            (*self.as_raw().add(index.into())).frequency.try_into()?
-        }))
-    }
+    /// Returns a copy of the entry at `index`.
+    ///
+    /// # Errors
+    ///
+    /// Returns `EINVAL` if `index` is at or beyond the end of the table.
+    pub fn entry(&self, index: usize) -> Result<TableEntry> {
+        let table = self.as_raw();
 
-    /// Returns flags at `index` in the [`Table`].
-    #[inline]
-    pub fn flags(&self, index: TableIndex) -> u32 {
-        // SAFETY: By the type invariant, the pointer stored in `self` is valid and `index` is
-        // guaranteed to be valid by its safety requirements.
-        unsafe { (*self.as_raw().add(index.into())).flags }
-    }
+        for i in 0..=index {
+            // SAFETY: By the type invariant, the table is terminated by
+            // CPUFREQ_TABLE_END, and we never advance past it.
+            let frequency = unsafe { (*table.add(i)).frequency };
 
-    /// Returns data at `index` in the [`Table`].
-    #[inline]
-    pub fn data(&self, index: TableIndex) -> u32 {
-        // SAFETY: By the type invariant, the pointer stored in `self` is valid and `index` is
-        // guaranteed to be valid by its safety requirements.
-        unsafe { (*self.as_raw().add(index.into())).driver_data }
+            if frequency == bindings::CPUFREQ_TABLE_END as u32 {
+                return Err(EINVAL);
+            }
+
+            if i == index {
+                // SAFETY: We have verified that index is before the termination entry.
+                return Ok(unsafe { TableEntry::from_raw(table, index) });
+            }
+        }
+
+        Err(EINVAL)
     }
 }
 
 /// CPU frequency table owned and pinned in memory, created from a [`TableBuilder`].
+///
+/// # Invariants
+///
+/// The entries are terminated by `CPUFREQ_TABLE_END`.
 pub struct TableBox {
     entries: Pin<KVec<bindings::cpufreq_frequency_table>>,
 }
@@ -292,10 +318,10 @@ impl TableBox {
     ///
     /// # Errors
     ///
-    /// Returns `EINVAL` if the entries list is empty.
+    /// Returns `EINVAL` if the entries are not terminated by `CPUFREQ_TABLE_END`.
     #[inline]
     fn new(entries: KVec<bindings::cpufreq_frequency_table>) -> Result<Self> {
-        if entries.is_empty() {
+        if entries.last().map(|entry| entry.frequency) != Some(bindings::CPUFREQ_TABLE_END as u32) {
             return Err(EINVAL);
         }
 
@@ -317,7 +343,8 @@ impl Deref for TableBox {
     type Target = Table;
 
     fn deref(&self) -> &Self::Target {
-        // SAFETY: The caller owns TableBox, it is safe to deref.
+        // SAFETY: By the type invariant, the table is valid and terminated by
+        // CPUFREQ_TABLE_END. It remains valid for the lifetime of the returned reference.
         unsafe { Self::Target::from_raw(self.as_raw()) }
     }
 }
@@ -331,7 +358,7 @@ fn deref(&self) -> &Self::Target {
 /// The following example demonstrates how to create a CPU frequency table.
 ///
 /// ```
-/// use kernel::cpufreq::{TableBuilder, TableIndex};
+/// use kernel::cpufreq::TableBuilder;
 /// use kernel::clk::Hertz;
 ///
 /// let mut builder = TableBuilder::new();
@@ -344,16 +371,19 @@ fn deref(&self) -> &Self::Target {
 ///
 /// let table = builder.to_table().unwrap();
 ///
-/// // SAFETY: Index values correspond to valid entries in the table.
-/// let (index0, index2) = unsafe { (TableIndex::new(0), TableIndex::new(2)) };
+/// let entry0 = table.entry(0).unwrap();
+/// let entry2 = table.entry(2).unwrap();
 ///
-/// assert_eq!(table.freq(index0), Ok(Hertz::from_mhz(700)));
-/// assert_eq!(table.flags(index0), 0);
-/// assert_eq!(table.data(index0), 1);
+/// assert_eq!(entry0.freq(), Ok(Hertz::from_mhz(700)));
+/// assert_eq!(entry0.flags(), 0);
+/// assert_eq!(entry0.data(), 1);
 ///
-/// assert_eq!(table.freq(index2), Ok(Hertz::from_mhz(900)));
-/// assert_eq!(table.flags(index2), 4);
-/// assert_eq!(table.data(index2), 5);
+/// assert_eq!(entry2.freq(), Ok(Hertz::from_mhz(900)));
+/// assert_eq!(entry2.flags(), 4);
+/// assert_eq!(entry2.data(), 5);
+///
+/// assert!(table.entry(4).is_err());
+/// assert!(table.entry(usize::MAX).is_err());
 /// ```
 #[derive(Default)]
 #[repr(transparent)]
@@ -628,8 +658,8 @@ pub fn freq_table(&self) -> Result<&Table> {
             return Err(EINVAL);
         }
 
-        // SAFETY: The `freq_table` is guaranteed to be valid for reading and remains valid for the
-        // lifetime of the returned reference.
+        // SAFETY: The `freq_table` is valid for reading, terminated by CPUFREQ_TABLE_END,
+        // and remains valid for the lifetime of the returned reference.
         Ok(unsafe { Table::from_raw(self.as_ref().freq_table) })
     }
 
@@ -797,7 +827,7 @@ fn target(_policy: &mut Policy, _target_freq: u32, _relation: Relation) -> Resul
     }
 
     /// Driver's `target_index` callback.
-    fn target_index(_policy: &mut Policy, _index: TableIndex) -> Result {
+    fn target_index(_policy: &mut Policy, _entry: TableEntry) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
@@ -818,12 +848,12 @@ fn adjust_perf(
     }
 
     /// Driver's `get_intermediate` callback.
-    fn get_intermediate(_policy: &mut Policy, _index: TableIndex) -> u32 {
+    fn get_intermediate(_policy: &mut Policy, _entry: TableEntry) -> u32 {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
     /// Driver's `target_intermediate` callback.
-    fn target_intermediate(_policy: &mut Policy, _index: TableIndex) -> Result {
+    fn target_intermediate(_policy: &mut Policy, _entry: TableEntry) -> Result {
         build_error!(VTABLE_DEFAULT_ERROR)
     }
 
@@ -899,7 +929,7 @@ fn register_em(_policy: &mut Policy) {
 ///         data.generic_verify()
 ///     }
 ///
-///     fn target_index(policy: &mut cpufreq::Policy, index: cpufreq::TableIndex) -> Result {
+///     fn target_index(policy: &mut cpufreq::Policy, _entry: cpufreq::TableEntry) -> Result {
 ///         // Update CPU frequency
 ///         Ok(())
 ///     }
@@ -1254,9 +1284,9 @@ impl<T: Driver> Registration<T> {
 
             // SAFETY: The C code guarantees that `index` corresponds to a valid entry in the
             // frequency table.
-            let index = unsafe { TableIndex::new(index as usize) };
+            let entry = unsafe { TableEntry::from_raw(policy.as_ref().freq_table, index as usize) };
 
-            T::target_index(policy, index).map(|()| 0)
+            T::target_index(policy, entry).map(|()| 0)
         })
     }
 
@@ -1311,9 +1341,9 @@ impl<T: Driver> Registration<T> {
 
         // SAFETY: The C code guarantees that `index` corresponds to a valid entry in the
         // frequency table.
-        let index = unsafe { TableIndex::new(index as usize) };
+        let entry = unsafe { TableEntry::from_raw(policy.as_ref().freq_table, index as usize) };
 
-        T::get_intermediate(policy, index)
+        T::get_intermediate(policy, entry)
     }
 
     /// Driver's `target_intermediate` callback.
@@ -1333,9 +1363,9 @@ impl<T: Driver> Registration<T> {
 
             // SAFETY: The C code guarantees that `index` corresponds to a valid entry in the
             // frequency table.
-            let index = unsafe { TableIndex::new(index as usize) };
+            let entry = unsafe { TableEntry::from_raw(policy.as_ref().freq_table, index as usize) };
 
-            T::target_intermediate(policy, index).map(|()| 0)
+            T::target_intermediate(policy, entry).map(|()| 0)
         })
     }
 
diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
index 62e44676125d..5c86d1b7ab99 100644
--- a/rust/kernel/opp.rs
+++ b/rust/kernel/opp.rs
@@ -55,7 +55,8 @@ pub(crate) fn new(table: &Table) -> Result<Self> {
         /// Returns a reference to the underlying [`cpufreq::Table`].
         #[inline]
         fn table(&self) -> &cpufreq::Table {
-            // SAFETY: The `ptr` is guaranteed by the C code to be valid.
+            // SAFETY: The table returned by dev_pm_opp_init_cpufreq_table() is valid for
+            // reading and terminated by CPUFREQ_TABLE_END until `self` is dropped.
             unsafe { cpufreq::Table::from_raw(self.ptr) }
         }
     }
-- 
2.47.3

