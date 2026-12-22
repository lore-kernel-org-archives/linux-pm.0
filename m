Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942524;
	b=xZwLAS789qQvGuR2eYGGdY1RJiJiustL/1cISex+82id62EVo5CC9lb8DKAJJ7Rqx+YI
	 RCsK4qEODSlX322cVDTMSV/Yici0hUT8GKERDlihlLmY8kgwTEZcLc+4HqzL0Ou9GcnyN
	 byc6e2E25dCqw+cLDptIj766K8nMYAXqBj2LrdopijU6qVKLQiH1v3WBPGUK4i8em2ZOR
	 lILKv0cN2gkFJv+aRQ2IHGdjrp6wRpe1yNqXEsmaJtY6dFFSPtmdn1XkKEKx59De5ZeLX
	 ZQIqre4bivhSUCyP9lNoH9ICEuPkgH8PURmgWWAQkdcG/QSmSPO/uE40qGjmg9MOuIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5VziACOXxX8nU+gFcOAV59IFp2+DheMIToZP7blv2CI=;
	b=Y1WBhNmX/62MSYpJGQ+TBtHkiXUUWCzr8J7Y++7ua1yuUNa8OST8RRfA5j5oDkJWM2qv
	 ZGLpYlURsDDL/wVO3Rp20Q3aY8c+I5iwXsPtrqrOuZYcwMOMx3AcJxmgl5nDXLONJZvl7
	 us8IyBNeh0kalkJ7kx0wAowuMnnGexW1+Hnxs20GYBX7KwzowJD0wNfztBMX8TChU+RoJ
	 fCggwSCOI+HTtRFZTfSi0M93innPWPbQs4uQLP+HLGaL8RYm3NAsgP+NNkvMYgLpkpe/v
	 D/W8lsAOAK/ArqglMJb/O6zigSUacueXM2tQmaqIFwPgozv+2CbPOZZQOf+nehEgosg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebFXkPY6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58380606A31A;
	Tue, 22 Dec 2026 12:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebFXkPY6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942523;
	b=SQiYP97L38ta91Fojo6sLX6/Syjxl6TzMlQkfEi0K9EmjHnebVXyX63QmkGGB38BfhLx
	 tLEGbI4dnNMPsOHbclTLoVc2uUzeRVRBK3uw6nV7KWy0890y1Mc1dyVTkaWw6WviAiIQv
	 4kwLTsn2La/7qwQGKAah7j9QQd+KqShzXfA9WGlr2AlaKV0R1c8emjKqLv41BUcOUAJa2
	 P0TZmui01g393cfoPH3Be9lQkQLyl8l01AfBkktk5uf8uQVoIRBHBw76P2GzUb4C2Mmt3
	 itWpV+vIeEADpb7zTqs8+/gBlqRaeMYvDoSl0gajj1zJ/43+2b8JihJNLSP9nvJhvew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942523;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5VziACOXxX8nU+gFcOAV59IFp2+DheMIToZP7blv2CI=;
	b=V8okXnxsBiXuqTxvNx+O5wR6cPnCKUeXW39oZH0hY9SXCY6lYOZJASdK/3EhhjnSqCqA
	 +D1JJFiMFsD9m1fVTEHCflSMot71HjxIBt18RtBGwljeUApJiypBpxlQLFyHBhvbtSloe
	 6jXntMVIxxDjzDvnZdRzs/Jzm+bWLA9hLNIh/JAguHhpl6eVaJe8tUDQTLt+VwlxaFzug
	 w3k6WvSGuDnP3eJ9EpGOq/Bez1XIMZCP/rz3KVxbXtUKgBWBqmFeJb/J6Bl1Ly8Wy86Pz
	 bO4vdACa4tjrEILP/xL3ukBjpXSeLUzNvFUzIFhB2nKPFx+Wiuhqf0Yt5iMw4oQIGng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 387011F000D9;
	Tue, 22 Dec 2026 12:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942523;
	bh=5VziACOXxX8nU+gFcOAV59IFp2+DheMIToZP7blv2CI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ebFXkPY6kX2Mjb705ujhRXRzNuq8UdgCdcmC1yOc90TfFTtt4hm++6jlJSW/fRwcP
	 m31WHSKfHMgfCF1oh9i7bFYDpI5YQN4fHqBoGggZYIHFaIqUjT0udsD+Dr0Kh0zvVu
	 l6E65yw+Z0anVjZkDepx+2whQHNCOOs1T/K4AlHYCdR8QvkrjKTYyhY6cOPdwSavZG
	 LpCyHH3V+Em0p8BURrnyR/LEA9SWxkr6EF6LJHG2k8d4OAP6t4SkeXB46qzEgLGGiG
	 3M2uKwn2nqVJno/oP9XKTKFqXLLUdDTEt/WJnHSDfcA7m4FjoO+OgX6BRWl+qlJKlu
	 aCrBiyWGbg5Tg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DA3C56780;
	Tue, 22 Dec 2026 12:28:42 +0000 (UTC)
From: Juha Jeon via B4 Relay <devnull+jjuha.vt.edu@kernel.org>
Date: Tue, 22 Dec 2026 12:28:24 +0000
Subject: [PATCH v2] rust: opp: hold the required device in ConfigToken to
 fix a use-after-free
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
Message-Id: <20261222-opp-required-dev-v2-1-87a7b33583d4@vt.edu>
X-B4-Tracking: v=1; b=H4sIAOdsKmsC/32Nyw6CMBBFf4XM2jFtDU1x5X8YFkAHGReAfUVD+
 u9S3Ls8ybnnbuDJMXm4Vhs4Sux5mXdQpwqGqZsfhGx3BiWUlkrWuKwrOnpFdmTRUkLT0SAa25h
 ajLDPVkcjv4/kvf2xj/2ThlA6xZjYh8V9js8ki/cnnyRK7GphjRSm1/pyS+FMNkKbc/4CPFnnS
 L8AAAA=
X-Change-ID: 20261215-opp-required-dev-8aec09d9850f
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
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Juha Jeon <jjuha@vt.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797942522; l=6373;
 i=jjuha@vt.edu; s=mir6; h=from:subject:message-id;
 bh=Zun64/XS4fHlUixuxFjz76w+OlTMePgxDWa1i7N78Do=;
 b=65Q0RlyKVEXBnaYlrQB71d1CspOjiBoEE9LB2YBDWit+ftdoDukm94GVxKp4oXy2ibZRRL7D6
 qmpmGTQqbTCAW/KxxVScQUxzQdbiD5gRFzjlxbj8L8Gtj79MpzDloAG
X-Developer-Key: i=jjuha@vt.edu; a=ed25519;
 pk=+Su1nHA9TVNSDwJn1gukeF/8lCMOto+hEOEZR8XHrvU=
X-Endpoint-Received: by B4 Relay for jjuha@vt.edu/mir6 with auth_id=1882
X-Original-From: Juha Jeon <jjuha@vt.edu>
Reply-To: jjuha@vt.edu
Content-Transfer-Encoding: 7bit

From: Juha Jeon <jjuha@vt.edu>

Config::set() passes the raw pointer of the device stored by
Config::set_required_dev() to dev_pm_opp_set_config() and then drops
the Config, and with it the ARef it holds to that device. The OPP core
takes no reference either: _opp_set_required_dev() stores the pointer
in opp_table->required_devs[], and _set_required_opps() uses it on
every OPP change until the configuration is cleared. If the required
device is freed before that, the next OPP change reads freed memory.
Safe Rust code can get there. So, the abstraction is unsound and the
SAFETY comment on the dev_pm_opp_set_config() call is wrong for the
required device.

Keep a clone of the ARef in ConfigToken. Fields are dropped after
Drop::drop() returns, so the reference is released after
dev_pm_opp_clear_config(). Update the SAFETY comment to match.

No in-tree driver calls set_required_dev() today. In a test, a module
with no unsafe code calls set_opp() after the required device has been
removed. On v7.4-rc5 (arm64 QEMU virt, KASAN), every iteration gave
this report:

  BUG: KASAN: slab-use-after-free in dev_pm_domain_set_performance_state+0x3c/0x8c
  Read of size 8
  Call trace:
   dev_pm_domain_set_performance_state
   _set_opp
   dev_pm_opp_set_opp

With this change, none did.

Fixes: ce32e2d47ce6 ("rust: opp: Add abstractions for the configuration options")
Cc: stable@vger.kernel.org
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Juha Jeon <jjuha@vt.edu>
---
The fix could instead go in the OPP core with get_device() in
_opp_set_required_dev() and put_device() in _opp_put_required_dev().
That would cover every user of required_dev, but the C users today
(genpd and dev_pm_domain_attach_list()) clear the configuration before
the required device goes away, so they do not need it. I can send the
C version instead if you prefer it.

With either fix the removed device stays allocated until the
configuration is cleared. genpd has taken it off the domain and set its
pm_domain to NULL by then, so later OPP changes skip it.

ConfigToken does not hold the device passed to set() either. The OPP
core keeps bare pointers to it in four places. The clocks named in the
configuration and the table's own clock keep a pointer to its name,
which clk_summary in debugfs prints. The table's interconnect paths
keep the device, and interconnect_summary and the icc_set_bw
tracepoints read its name. The tracepoints also read it when the paths
are put as the table is freed, which can happen inside
dev_pm_opp_clear_config(). The table's device list keeps the device
until the table is freed, and debugfs reads it there when a table
shared by several devices is released. So, a ConfigToken kept after its
device is freed can lead to reads of freed memory, but only through
debugfs or tracing. None of these is reproduced. C callers have the
same rule. Holding a reference to the device in ConfigToken the same
way as the required device would cover the usual case where only one
device uses the table. I can send that as a separate patch.

Tested on v7.4-rc5 (arm64 QEMU virt, KASAN) with a test module that has
no unsafe code and test-only scaffolding, a genpd provider without
hardware and a bus whose unbind removes the required device. The
control keeps its own reference to the required device. Each case ran
15 times, 2000 iterations per run. Iterations with a KASAN report, the
same in every run:

    v7.4-rc5               test      2000
    v7.4-rc5               control      0
    v7.4-rc5 + this patch  test         0
    v7.4-rc5 + this patch  control      0

rust/kernel/opp.rs and drivers/opp/core.c are the same in v7.4-rc7. The
patch builds on v7.4-rc7 and applies to next-20261211. The test module
is at https://github.com/jjuha0/rust-opp-required-dev-test/tree/v1.
---
Changes in v2:
- Add Cc: stable (Andreas Hindborg)
- Reword the SAFETY comment as Andreas Hindborg suggested
- Add Reviewed-by from Zhongqiu Han
- Link to v1: https://patch.msgid.link/20261215-opp-required-dev-v1-1-a50d8108b663@vt.edu
---
 rust/kernel/opp.rs | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/opp.rs b/rust/kernel/opp.rs
index 62e44676125d..c18af86e6be2 100644
--- a/rust/kernel/opp.rs
+++ b/rust/kernel/opp.rs
@@ -314,12 +314,17 @@ fn config_regulators(
 ///
 /// Returned by the OPP core when configuration is applied to a [`Device`]. The associated
 /// configuration is automatically cleared when the token is dropped.
-pub struct ConfigToken(i32);
+pub struct ConfigToken {
+    token: i32,
+    // The OPP core keeps the required device's pointer until the configuration is cleared, and
+    // takes no reference to it. Keep one here; it is dropped after `dev_pm_opp_clear_config`.
+    _required_dev: Option<ARef<Device>>,
+}
 
 impl Drop for ConfigToken {
     fn drop(&mut self) {
         // SAFETY: This is the same token value returned by the C code via `dev_pm_opp_set_config`.
-        unsafe { bindings::dev_pm_opp_clear_config(self.0) };
+        unsafe { bindings::dev_pm_opp_clear_config(self.token) };
     }
 }
 
@@ -492,10 +497,14 @@ pub fn set(self, dev: &Device) -> Result<ConfigToken> {
 
             // SAFETY: The requirements are satisfied by the existence of [`Device`] and its safety
             // requirements. The OPP core guarantees not to access fields of [`Config`] after this
-            // call and so we don't need to save a copy of them for future use.
+            // call, except the required device, which it uses until the configuration is cleared.
+            // The returned [`ConfigToken`] keeps a reference to the device until then.
             let ret = unsafe { bindings::dev_pm_opp_set_config(dev.as_raw(), &mut config) };
 
-            to_result(ret).map(|()| ConfigToken(ret))
+            to_result(ret).map(|()| ConfigToken {
+                token: ret,
+                _required_dev: self.required_dev.as_ref().map(|(req, _)| req.clone()),
+            })
         };
 
         // Ensure the closure does not accidentally drop owned data; if violated, the compiler

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261215-opp-required-dev-8aec09d9850f

Best regards,
--  
Juha Jeon <jjuha@vt.edu>


