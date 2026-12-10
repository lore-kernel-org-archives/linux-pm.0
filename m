Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944674;
	b=KOsSkdDdFXdkGtZNaISAek5VyB+eBLCnRQkb1X1BUoCH3f0r5D6DxLglS1C9ABF9LjwF
	 HxPEl4sueRbxoljhhsEHE7aQGxYWiXON7xYG9eoTa/rY5RFSwvgQwfldEpukeTsr31yPZ
	 5+y0jSH8Lk7Pkjh0k3WtxJHHNlLYS4YuiTigc6FCPpDx+azgTAShBWCFCSLtMMlx4cCVJ
	 mJIUSI6ktUTc6tn0BrhNhHts3hh5pF90E+k3dW8xyAEHprBd823CSAEQ0Nn/C/dH7QziB
	 6xJRZ2d1Iv4JNg3ebvuskbgj07chIO7KWUttij5Da54NtVbBkCRp2dYXkvf6a7ix2WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944674;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vknE/mSO/kZI74W3/80YBaHViLoNlwiIBrMi5wqgDt8=;
	b=khAbRX6gVjB58Y3rSuAQGYU/wf/kD57QEVkN2f2jl+U2qdkQtffqTzEqeDK6Bw4jMObq
	 psmNPPYP9YHw/MwN1H6AB3cRQusEayeSbjdNfLv3C3kJZeIYnCeJ0agIHCYCQuT4ft0uL
	 GiV+eQgxWreKmiOtkE3xIO6qukFfT1VBz6w6KivwzLH42vpU5B5kuwx3qTErv6lWz8hHq
	 kQZsGckoOUwsGCm5uMcEO0udh/wGsG9eLRiGBOVxXoYYjPh0yui6FNZSH1cKA75o9iapi
	 lFcMRfBNHPVSFg8SIhIdjmkbkcn39X1lv4t6YjAT18ROG77Tt1/ORExhBnBIpfXtgyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RBbLe7cP;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PIPVQkwC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1FD606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 23:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RBbLe7cP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PIPVQkwC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796944672;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vknE/mSO/kZI74W3/80YBaHViLoNlwiIBrMi5wqgDt8=;
	b=RBbLe7cP/6X1GdwXsTmIeBdghjc0ulsPuec6Uk4ShKxaUmk0SQa+O31nqPu6utyVjSxuQN
	CPivJW38n1A83rmVPq7nDRcMgYjO/6ml4cxli+AeiAM0saKxxy0qqrNS0xCh64SvKHe9iq
	rk0kI3b6Gkd5NNpUboYziiVy3AEzqiQ=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-320-e3NprQdPNtWxrzX8EBf5dQ-1; Thu, 10 Dec 2026 23:17:49 +0000
X-MC-Unique: e3NprQdPNtWxrzX8EBf5dQ-1
X-Mimecast-MFC-AGG-ID: e3NprQdPNtWxrzX8EBf5dQ_1796944669
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94975041698so23078485a.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796944669; x=1797549469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vknE/mSO/kZI74W3/80YBaHViLoNlwiIBrMi5wqgDt8=;
        b=PIPVQkwCzJUicxWINyBlywli1lX3PPLyne//3mpmEPsGi+KFwpMsG0KC7az6SWkPAp
         SYTecj3jthhLDSkxex7fY+8MZ65nFX6b3TJy2nNYJL2IJjGDT710JSgLl4uRON2fWF5c
         hMkuz47Sc1LkRTDrxT+OHwyc/LOjmBfsQzqNmxri4wPkKha0g/u826iWFcHVou/L+p6l
         0zAP3M6P68drwz0bklJfDVlG5SPIq/dW1tMeVS9zqoU5J0PZedRCaWwo2efEslPWrBKq
         4U3uBud1rxw7eBKrv5GPN1KLeulFTS/k1c9jB91apQu2piy9f2f+FO7bNTX8UbUQ/fiB
         YXUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944669; x=1797549469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vknE/mSO/kZI74W3/80YBaHViLoNlwiIBrMi5wqgDt8=;
        b=h7xoXY3FLxDbkDe2PX9kO6AteKwiGSMwBkvKO6JYKM794R1dMJASEH4+j0rfO0dS7r
         9cB/7RNY97dbCwZ1jzJCexYvQ3XzWl/OByRMIkH7DvvcmllhwrWf1bvLpRbXRvTZFM8i
         ZytMQS5gVuLphuX6gMczcvlDAmyWnkeDMR8NNqHbIzu4rAxOKrQCtawOcTRNo12rr3ra
         mN/mYxcdwV62CBxCgBd6MeJFJsXiLGU6F6woCBxjJPO1hQjA15wR7WXfH1XjGp1qxz9L
         TULrp+Yj8b9rttcEtcSnLmKflQm1d7dHnllRMZekDA0lEy/xR9zlphnnl81PAK8KUWal
         yGKw==
X-Forwarded-Encrypted: i=1; AL+hErHWNsoZggRVlBTlKh+dPQop3RaMpIcQ39jsrkciS5gT84bprutSaJ71iQciOE3kt9Ima6pd8PLWig==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tFWbhu5x1TN1yFXsYvvgL5Y+iNJ6uN0KXOZSifQjs1MH6/Crk
	zkKTVSmCH3y9AfG7yomMzS64XskSBggGfWyBEp/B02l4FBWO7m76Ag78/LseFYGxo7H19rYXN0F
	W9N6iU+yzgvQESiprfrLkRzVRifa1RY4FGjS6WPAx+wRS+2J547fTHJchPHVj
X-Gm-Gg: AZFdTZfVDa9ODgIiLsjAJ3yJIfC+itfBVdX9/ytJPZZ8jwZDTfAi9jssctcqebIYQdH
	VXK9bsYsTFAiA4rAkNVq1/mPRfMelkPcAtEnZtsOplPtDNKw95JlKKO3d0zVRDYBsHgS7p796pH
	fC778s7Di/kginbDHm5ECMRxVBeQThLJh5MNy8v8Ck16EX3MUNsIm71Wlmm0dplOghXG8IS2IWq
	wXF29ulDP84z2GkQWhnp7i/GX89lOemyivOtx6V1vnOlh1aOqZJqDPhoPtx7+jvjxQRU5x+d0IL
	BHjA7VXS0jcF3K2urO3SLHuPPQ8bR3Hxg29rblwNHR8Ng9MXzPuT5g2/OOgiUSadXlWM4Tf8LR1
	9smTo/KuPhlQlzYNxI+mS5huz6bHusgm/7oleKx0cduN9MDDZmt5CqQGFJppb2qTAvBsU6TazjM
	STl5ktxTGWZ2iClGZiO/c=
X-Received: by 2002:a05:620a:1991:b0:949:6f45:8244 with SMTP id af79cd13be357-94ae63c0ea2mr137302485a.40.1796944668954;
        Thu, 10 Dec 2026 15:17:48 -0800 (PST)
X-Received: by 2002:a05:620a:1991:b0:949:6f45:8244 with SMTP id af79cd13be357-94ae63c0ea2mr137298485a.40.1796944668242;
        Thu, 10 Dec 2026 15:17:48 -0800 (PST)
Received: from localhost (pool-96-230-193-249.bstnma.fios.verizon.net. [96.230.193.249])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f3232sm78146685a.37.2026.12.10.15.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:17:47 -0800 (PST)
Date: Thu, 10 Dec 2026 18:17:46 -0500
From: Eric Chanudet <echanude@redhat.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
Message-ID: <axsxIFFo-llZoLsH@echanude.csb>
References: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>

On Sat, Dec 05, 2026 at 11:39:58PM +0800, Xilin Wu wrote:
> When the SoC leaves its deepest system low power state (CX collapse and
> AOSS sleep), the secure firmware (icbuarb_target_d4_exit()) restores the
> QoS and safety registers of the aggregate NoC, including those of the
> PCIe master ports, e.g. the XM_PCIE3_0 QoS generator at 0x1712000. If
> every PCIe controller is in D3cold, Linux holds no vote on the PCIe NoC
> (PCI0) and its configuration path (CN1), so these writes hit an
> unclocked NoC: a fatal NoC error, the secure watchdog expires and the
> board is reset by PS_HOLD during s2idle.
> 
> Mark both BCMs keepalive. They then get a minimal vote in the active and
> wake sets but none in the sleep set, so the NoCs are clocked again when
> the firmware runs on wakeup, without keeping the SoC out of CX collapse.
> 
> Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> Fixes: 2cc0e7454c78 ("PCI: qcom: Add D3cold support")
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---

Reproduced the crash on resume with master (15e8f9651c20), on the x13s.
Applying this patch fixed it.

Tested-by: Eric Chanudet <echanude@redhat.com> # sc8280xp-lenovo-thinkpad-x13s

-- 
Eric Chanudet
