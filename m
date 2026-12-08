Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772811;
	b=l5VPu0ENtIQgn18Z+Ffit1YmhmsOnwj/2z8PjDvHxjip5gVr72L83Cr3NYIkG5Nj2OtM
	 SFC8hWQCmVPXRVMbBXfB1asn0fmlIZFRzj6LFl5NVz7hRAvSPsTvoj5xhCho9qfxmqh2n
	 MpoM54dUOeU4cwTcnxuvIasnBxurFmydQ9YKP2hYRpu8prntihxmM/FWcNLV4REgEmU9E
	 +oXFokSO7/i3LdzJOPjQkwaZPwZ5nNzEONi09IUvE3xA1WMJ8ojJMWMuJU0Em9H+Zh6Fl
	 gmJlsyBmEa3TMsRej6E6M9PTc/Egb4zFaVrOL8NJeFnqaadWvnIRMqqPcStn8m7eI1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dbvy0Hq1me5sY9NbiNz7a9Q0+PIbFlD5veXrQGzs9s8=;
	b=xDnghmwxPHXxJ+ObMbOhL1TlUKWTdUkKzYjhWxIwxPZra41JbvS5yrWcYsupsG1jyDCN
	 jMAn0Z4UG4NfwdhoOlCGlGKanrGqVj2FqxFUS66I0kqq8b/dQeOq/mJlcNdM5Z7Cjhthk
	 /zhfsqVxJbo1pp/hsnusDe14uwKxZvEySUywy1XU6674I1mnpDJbVRHYQjORCC/Ss1+hr
	 n7AGknlYJP5vbN1yA77ZGOkpdqOca+TB5CuW2ojXlSYMpBN+eqFfWEV65NlKvgySYA7ZP
	 9TwXcCcBkk9z6rmY/gYToqP5CWX3UaWJTr8QULkApHiif0iaKFVEvOfiFRO77/JRqCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=j+9VIyM6;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5957A606A330
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 23:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5957A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=j+9VIyM6
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso645423eec.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 15:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796772810; x=1797377610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dbvy0Hq1me5sY9NbiNz7a9Q0+PIbFlD5veXrQGzs9s8=;
        b=j+9VIyM6wyJEhS7LTjXwGofpZE1+kbTlDSENCfD8b/cKLLoPuFthjl+cyE9z3ykaqA
         DxbSl9s6YHfX1OVwyhNgz3MQgLmfmqJdQyBZt5nHZS+IhF54fHp0wsMnbe+63zASEEho
         UTmRX6pEhSq3sH1RaSShRi31B8odUvZ0FVWh5RPjYOncRIO53RIreqySpghxu0wo7al1
         1sLjMf2chw2n9Kv5yeI1KQzHeNjXdpE6G7bai1BozUM9OTf+oMYx/iHr4XC061Ttb+JX
         C1wGmNbfrl2/hZD+SSE78+MwbotSCWvrdXYvvMb+/cVlEYQYzUJSvcK+Cp6WAgpj9xd+
         vAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772810; x=1797377610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dbvy0Hq1me5sY9NbiNz7a9Q0+PIbFlD5veXrQGzs9s8=;
        b=gxJQtQzypaPJHVEdgSelv3a9J1BgML+q+Sw2RVv3IBEkZrTNziFCH1l5uf+luWcmag
         Gw7bSZ3+OYArGUm/dxPgZDBRNDtVhWAtrIkqG57WfndV2C8cK+ghGBbLeymDLMP3NB62
         tjgMiAzjJOjhoTVOKV6tK0BWZ1OCAW0WLr0883xhGrxpVkZfAbLUl1SA61p9I+zHpN8U
         8gsoqBCdCAtgAG8Ap/XfSM0sKZC7eyXBQa/vjkINnJzJ3QWZBBlBT9wy5Ibp+EU3NIlo
         cXzkSICW1mDC1+sVYaIpAbZhTBVExR941/1jmCM6YEIH8sLErP1dxEZDUp6ensIBpB4R
         mr2Q==
X-Gm-Message-State: AB4q+uGAtkGjyfA6TXWK8blsfUUtpcDiB04z76yVUMrBJV8MZXvU5Znu
	Vh9zeEW68BJwGsQ8sualfqk7e72H5snW2vEdCSY+9wlEKnPLdJN9s1ny/dz+8kOuIhI=
X-Gm-Gg: AZFdTZdTKuOAebp8INoH/po6WCDJx9p1xw3Ol9CojCtt0Mun8lwKS46WVIIVCvvVWEM
	jqpdZHI+88XRokW+/KLbybuaITMLpiCTBCMOxkTDnjbBjTz0E+UhtPX4ltoJBit1iOdDLQ5Lewx
	Ld+8By9aX3cX2bHqEYGxFAA6DXdrNuRgzfRK+qq8Y59v6vYv3zF+xwTjqK/X1gOOSw3bX5ksPb2
	PWXdiz7wRzoTm67HD4ftS1I0mT7C47RZJZr21oTgD4pnkzBWNVm532Zq821U61uLz5SpUsYPL0+
	c5Eqfn6SqEPLHHQZo4u8od4dAvILHeoq9o0JyNCzrg4/5XG+dvoFwctUu/ejcZGUElNDPA5STu2
	hOFrpjdST9cByUcw6zBAZuPYLDWSZ2LF1hiF7WRYB1Cm/G/Dbhl6kjJVYGF3T4ut0oePioWO47m
	uGx5D8dXMc/dw+PKjcDSufj94djZXUJYnmqtWzkuEAsQvNQNnSHDxYsGROa8FWu+eGfRswBkysW
	vCc95ufVBYAN5LU3yOBnX165WjSQw7/6NQ9g1tlbmxhFNyIIY3s8Q2JS75bZVFW9VHHQkhbppM7
	rNJzEbD+yN8GmPtxVtVgYnJoMnBHcqXZ47s5Z9d4Td6vQqKZOak5dwLanuftqIfN7Op0
X-Received: by 2002:a05:7300:f894:b0:387:235e:da0a with SMTP id 5a478bee46e88-389bc5b43aamr834671eec.22.1796772810395;
        Tue, 08 Dec 2026 15:33:30 -0800 (PST)
Received: from guest1.. (charm.ics.uci.edu. [128.195.4.118])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm1373286eec.6.2026.12.08.15.33.29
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
Subject: [PATCH v3 1/2] rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
Date: Tue,  8 Dec 2026 23:33:27 +0000
Message-Id: <20261208233328.213037-2-pgovind2@uci.edu>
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

`_mask` is never read after `init()` and does not need to be stored
in `CPUFreqDTDevice`. `CpumaskVar` does not implement `Sync` (or `Send`
with `CONFIG_CPUMASK_OFFSTACK`). Removing it is necessary to allow 
`CPUFreqDTDevice` to implement `Send + Sync`.

Reported-by: Dylan Zueck <dzueck@uci.edu>
Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
---
 drivers/cpufreq/rcpufreq_dt.rs | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
index 2b1f18b7a1e7..69b1ad66f5ac 100644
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
@@ -140,13 +139,10 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
         // SAFETY: The returned `clk` is not dropped while it is getting used by the C code.
         let clk = unsafe { policy.set_clk(dev, None)? };
 
-        mask.copy(policy.cpus());
-
         Ok(Arc::new(
             CPUFreqDTDevice {
                 opp_table,
                 freq_table,
-                _mask: mask,
                 _token: token,
                 _clk: clk,
             },
-- 
2.34.1

