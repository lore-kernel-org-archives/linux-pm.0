Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233252;
	b=HfqsPG/w1qGUU51fSR+1ok/07sWldXod0uuJBeIeuIZGIB712ZEDr2aFkeIfUgI+1beq
	 Kb2csOu4poVWqlfKhoPIEm/pdtsfyneCuGQ+oMuBpeQbO6HTuTJEVeItPwk8ZBV8aUf1M
	 kuViMUofzJRbhdyyierxsewZ8ck9Hv9GXGvku0FYbSJDFNuEHKKt7ATvCfu2VQ76o6LDs
	 gCF1VMh49136xhUAFkpjSi16AVGz/ovUZCPAKO0JqQ+hUJ2xk88sqtvfc2K7BjFll882A
	 cUVAhYrSD/NtpkFYqpXuHudz1UwOBg3iZy+uEt2iFWDLnjgp9jcJR796ymBojVoA+Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
	b=RtCA1/Jx6bplmT3QKbRMlqPxm1M67bj36+FahY3OscJmjaru+AdBGukAfdUnPEyKalMq
	 V+wDUH6rz2K/Dn894GxZv+8wfqDJMAvACc81QJ+yN5XqC0ByXTy7OyxaR0cvSDYuwt6vk
	 ZCb50KZEqkGAQov3GEZRhKIEWgCmlYabK1yd46sC7hEjJmybzoklBx4GOz2FGn8zD00Kd
	 sVCdZE1MqJYpO3vypx+q2bC8z6DVMZ/3YbM27ytRjSFAzSYsMeMEN25gEy6UrnCKv9PeB
	 p0oUxR+f35KWAVAb738iJMBc54jHCYqiIzk7SxFtN0Ddiq1poWxoum1LGpXKSdljtpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQXsbT+M;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE9A606A696
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 07:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE9A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQXsbT+M
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e785b41fso332421466b.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 23:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233250; x=1797838050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=aQXsbT+Md6UoZEjxjIrJyZQrvAww9b5nfEYC7aSz5UQWEI2dcTWYWFU7X3wNenZh4M
         E/6Wd0ADWG70nSGbfs+0uTWLkWKRhQ5lwV2BmwwuwSNSdpsAV+vM8EXQZsWVAQjlLpaP
         UWtBHr+6P/fzzgFWsv1n6faYHjmjRkyO6nBAuAqH8RKePdJeUVHwQgzqPnfJz0VM9QBD
         b3WVhGoFSK49bSvaRZZ4XUeeis2Nbf3G6n2L0OD9sK/IsV/IQfLKTEoG1cbBq0OBj0HJ
         lxygNXLxi5vAWKTbm0gnPSyo6Ll82cnDhQ4tk6JDm/dOei8a25Ea4Tq/82EBaFQKJaXY
         vjaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233250; x=1797838050;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BKO2oKikH5OGmbyNOw3G2kkqazKZx2eytpm30qg/bHI=;
        b=onbShJCn6qarDrCKZLGOZn3BA6ps+AuKSNQENeo3iw8w5ErWNiqfbuw55RHm12M+ri
         xMFi+Dsj0AWS7wSvzyEX2ypjl1zbhaqQEiM6LEPkpikQd3zXIhooaCkxZoCFaOhZvZOX
         Bhk0x9+VLihfbiV6PanHZQ453RxniMUnzkMU85WYocrOUAFo3MXsm+fOCrc7PVbgDSHR
         3A9WzgCqAPHBp3aoy3y8vJkfPKmFTfQVENazTiSnL3BczELZGB9SDYKZH/4n2iVe3/xc
         5mJGFIrm7WH4PZVnT9aBpzk8ebawMFGon/DDKjOUOrk/klyJxcGPKn5jD7iIPOmqUtiY
         nGrg==
X-Forwarded-Encrypted: i=1; AL+hErHDOZFiExX4Pww4KWg8YWLggls+5L+hHZz8NyeTHZ1wEH2Ie/dnNNEKeUgelRyFK4F4G/fJk0CPjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzn8mjB665HC8u/4QwAPeTTbrUGRP3SvO0ZhtB1pwVbDRqBhBY
	05+n/qcnLdNzsTVhT7S3tU05e0KTC/wc8iW88T2AyS+ZAn2rK+5+pnzc
X-Gm-Gg: AZFdTZeNUQpqAWNcvDKyLMwUcik7fAumEzyWKHoM/BTAiU+hzPnbG9Ng/Q5B7zaGExi
	Mn3VhGVxjqVzJCcx9/u8jF2vE+TbgXqooHFQcTYuLLXm1IDfzhJi16jYyVutFP4hQdf8ww6ro0K
	6SxGMFFLZjwi9PcxipbCohj2e9C3mez7Qtuq2dTHS2zHZZfcg6Wq8fc/KNwRuk3MT1MZLYZAhp1
	3QWardXmNpJ5JIZtcDKIX++LM1dDTDmK49yGuaxh/GUuhtebn+UVMNmgxFPKykZjFYbNWFA8S9y
	nIEtWkz/cr8rRVh5zNqhaWtDGZEjJo4kucnUCUel8ptA3wb1a7gWVXqbv435X5Ramej8ZaIqTCi
	BFkwroQX0YDmONA/IscHDji+oMDlcRG3fF6x+w82QtRdMDzM1ywBJHVZxGiaf/AO8Te6ICdF5F2
	qYUEghcBuo8QB7QD88lij+4p0hKxcp4wPcLtHQGYxZurTs5+omBJaGhl5yVoJ0snfZDS8ta1FS8
	FXLm/6YvGKVC/iTala78zCN2ZChRRpGgt3qIgV4U68VYCyRueKgTNxEEkKNCMtBw4ilzevY00ex
	3oi+dP2wR8WR/2wn/pY+p4+S8g==
X-Received: by 2002:a17:907:9408:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c55eddb114dmr365688666b.48.1797233249609;
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe359sm145637666b.75.2026.12.13.23.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:27:29 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 08:27:21 +0100
Message-ID: <20261214072724.2754410-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213165920.492db17b@fedora>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alessio,

On Sun, 13 Dec 2026 16:59:20 +0100, Alessio Ferri wrote:
> if you share a mmio trace (or a mmio-like trace) from the proprietary
> wl with me plus your nvram, I can try to generate the proper
> calibration code, so it will actually works on other devices.

Thanks, this sounds very useful. Before I collect data, some questions:

- What exactly do you need in the trace? Every register write in order
  (addr, value, read or write) from wl load up to "radio up", and again
  for one channel change? Or also the PHY table and radio accesses
  (they go through indirect address/data registers)?
- How did you trace on bcm4352/4360? I guess mmiotrace on x86 with
  PCIe. Here the d11 cores are inside an ARM SoC and wl.ko is a closed
  module for a 4.1 kernel, so there is no mmiotrace. I would need to
  hook the vendor register accessors myself. If you have a tool for
  this, please tell me.
- Today I have register, PHY table and radio dumps of the running
  vendor driver after init and per channel, not a write trace. Is this
  already enough for a first step?
- Which NVRAM values do you use? I can send the WLAN related part
  (pa*, rxgains, tssi, etc.) off-list, without secrets.

And where is your code for bcm4352/4360, so I can see how you turn
the trace into calibration code?

Thanks,
Wadim
