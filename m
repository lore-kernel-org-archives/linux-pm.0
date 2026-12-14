Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220940;
	b=Q5NGhfcQAyE1bMVzn0bOGSwTrWKT2KvwX32Be3WyOT7cSCc7I3ZtvN3ct0xF10SVEQGr
	 l5KhkWS0B1zbEFQV+e0wiQibKKdJxnNVCVynVc1rzz/nL5ofQa0YWHc8s7Q8bBMGmePtU
	 x4aOZCueL/b8dXXE55EL+Hk48tAKSpVAymxr2/uUZpYxguMP64i+UtLQgVW3mPGnp7/eQ
	 c8Yu/GR0ykW8w4v77u7fXltJYgUgoSrtFD5qGmyzFFIGRA1qBpUi+jRzPQJJbnoKkJsTL
	 wXaGMY7F87JgOgCqj3VGX1+4diwC7qi0S4LCaF9KHL76je40sPcaPmStfRwfqW4pk8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wPYPn6LUNzJUcruW0+R1XrKEmkQUHcH94kMIBxECqKE=;
	b=q7fHVz8t2teB3l53hK9cWMNf/urFqC/GvC7oSQshshlhU8fBOSXIugYiRLyED8F5f5Un
	 smJHrrd696peTz7r5Doardo3CjiUPeg+bZjw8IPj9sbGOUTWupzxLzruroBVeb4mrQGtT
	 EliRNnVbiGopeJ/7ygE+uF6+yS4P9y6kYFJDxc1VHwdxVi//8gW0WukUap96mtLtel2Em
	 qAKmV3SfsGTI8miqRijE4G/YkGG2NSKud4CTWNcoD/TZaaSzuA9syyW5SBQ829nKn4MC1
	 reI7d2160yHvYHW6nC8qwkhEsGFAG7yR9HNSfrNZcu7mRSZTVtA8nThayTkp+G5lNew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=oh22MPWo;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1981606A32E
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 04:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1981606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=oh22MPWo
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3554329c88.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 20:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1797220939; x=1797825739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPYPn6LUNzJUcruW0+R1XrKEmkQUHcH94kMIBxECqKE=;
        b=oh22MPWo2gSlTKbNGU7D4qxHWERSV202VknKXwjDdf8izo6pPBK2ffUxhKxazIqwzx
         u0a9TjIA2bX2JxW6trkg+cF1mlO+U9j7P89T8j+Y7OgwynVjlujoFm3DqfJ2PxdUBbZs
         UkI7I8ov0bwezuNn2JEKReAZco2IFA5tlpQBP4cTLfzY6ng9u98V/crrthsTRQQv+LwW
         ddB9V9lToxCyHkeSNV89KBacuvH4e12dX6zYXSPMXrDmBKPDgy/XPatVPwJWNl6SK8H+
         K97p1G+jvKe9VRvvqOw9IunqkxesRCf0lQYzoV2acrDJE57sCUTkdzMFq4mndgzxr5+A
         8BfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220939; x=1797825739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPYPn6LUNzJUcruW0+R1XrKEmkQUHcH94kMIBxECqKE=;
        b=gXd59FYVgr1q7zSnTTdDvOfcHS/FB4FmxtzN8H0sQhylcm2hgdevFMGQ3hmgqOpTlJ
         FkMSaSLExwQ3A6nSGPaYLsG/JN3VJla2fCGPm57gpuRacAorud2UfDnzB7WsgrYS2EFK
         mtjh5TJWQCQhgTVp0BPFKU7+EFPG46CgVV8EzrARJ8RBIJJkhorVGER+IlO4B0HKlPCZ
         7jvlvq6rlbtTtpDlqJ44IokVNxZ1Ea2pVHK1N/xG5YLsJsTlpPnze9CbyZx6w81qOe5e
         fzqIep0eVhRUtqIT/MkXN5ujdIgjaufnlBv1v+HTDk9ESFIRyj3EITAVmrfL9VzCxSfS
         mlmQ==
X-Gm-Message-State: AB4q+uGyM0V8seuFiock6Wwj82HHDfnsfjHDakhFzqBP9j0lR4WPNIXR
	RJ/026EdVLkdn/7us94bTz8WzQtYghO0DvdHTEe2KoemeJfsZhslJDnE+e8otSWEIBc=
X-Gm-Gg: AZFdTZehYfecoVopok+xUnZsAXo41GM5xmmj0KCpYUIhPecpVNlKAqwHg6/jyvCSrmM
	UN0qSHC/h62PoEUQhAQZ3QjANQv/CR+YvbiZEcN8gY+78SLrbsEXJyiG1A3bB/Ku48QD5FRg1XU
	xb2iSxFUOau1mH9iKKc+q1mU8rZAQOt6F1qsZE23qWjiKjvGuKjM+Y/PiOQ6+brgSupJCCIx0/3
	pZE5Y2ED9ENXnUbIoLtIpUCCuFGcjCTWWv+sNVmiq1NfCGJdBwD4kkRlq1+OyP83g5kXe5cwPq5
	gMiRjtb1jlOVnCELwSQsWQmZfJUsdPJAv12mWHsfZvATyeGoxrn3HstWbC9wC7yFMBLSXyCrdfQ
	edNX0WPmKoEm8d9Wi9EcFDpogPfrSUQozolZmhe3ToyxPnk7woiornu/wb2JtcOEXiF5LWYUrzl
	gb0tq5Jv2XroZSnLbrb+/kIgRr4j+8wfpUNTByF/v3qpydfSzC8PA1awj1FNIOaQK/hvd8++M6k
	HCP9RIA9hxaG0RtRLyhkmmWsDllDnIiz1GefmIS+EKUg9wnspTT+ow83R4YxJfN7isWYxYgQ4zN
	r1qLDRWKvBAxpqHT2QSHtXV/67EdfpZFU5BG+a3sC7RBgCz92buQl9HzNLEppSLTEUm2tiOI7RH
	Cz8WrzXPD14wNqQ==
X-Received: by 2002:a05:7300:7b92:b0:387:4814:2c64 with SMTP id 5a478bee46e88-389f6428ca1mr6978624eec.24.1797220938943;
        Sun, 13 Dec 2026 20:02:18 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm21906274eec.24.2026.12.13.20.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:02:18 -0800 (PST)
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
Subject: [PATCH v4 1/2] rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
Date: Mon, 14 Dec 2026 04:02:15 +0000
Message-Id: <20261214040216.288458-2-pgovind2@uci.edu>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214040216.288458-1-pgovind2@uci.edu>
References: <20261214040216.288458-1-pgovind2@uci.edu>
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

`_mask` is never read after `init()` and does not need to be stored
in `CPUFreqDTDevice`. `CpumaskVar` does not implement `Sync` (or `Send`
with `CONFIG_CPUMASK_OFFSTACK`). Removing it is necessary to allow
`CPUFreqDTDevice` to implement `Send + Sync`.

Reported-by: Dylan Zueck <dzueck@uci.edu>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
 drivers/cpufreq/rcpufreq_dt.rs | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b7a1e7..0479f6d3ade7 100644
--- a/drivers/cpufreq/rcpufreq_dt.rs
+++ b/drivers/cpufreq/rcpufreq_dt.rs
@@ -45,7 +45,6 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
 struct CPUFreqDTDevice {
     opp_table: opp::Table,
     freq_table: opp::FreqTable,
-    _mask: CpumaskVar,
     _token: Option<opp::ConfigToken>,
     _clk: Clk,
 }
@@ -146,7 +145,6 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
             CPUFreqDTDevice {
                 opp_table,
                 freq_table,
-                _mask: mask,
                 _token: token,
                 _clk: clk,
             },
-- 
2.34.1

