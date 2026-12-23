Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798047441;
	b=pOC7NjKeZD6MEqT0oEZ38m518v4evLF2HRvm8L3kCUzGnlq3hO+Zo3rC5Ppo+Gr7wEra
	 uHYfWEdRbTBjtGcltKjAT+MxPyfUVLis1NRib+nZpBTHV0KHdbS5111LFo5cnTWEkKtri
	 zDkhjywsvbuUxk92iYzoVOl8OyA8EJdlXhTXz2ljrzkHoi1KZU49gXiATkzK1IFfWmD4q
	 glVUrV9+VJcpM3e9Uk0F2WV7+97GcrpuHApXQMoGEtcwxJWADsyL4eNGQms/i46pOgtpl
	 QmS6qghn3Wm02ivaJyXJEm3e69YjlIZKFmRsv14fTpdU1cTY/YsmrbgE2g0Z8t0ZUIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047441;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=SuLUroIWToFhkN7p4NniXHbPXC3m8NSg71utKwqVuQ4=;
	b=Y8nDeGKZJQ7RzLuPCIXWuQx/Oi+DN2gSUxdSWvcdY5K0ntkt+6C9nJrmqlEdpoaAA02w
	 34pFHJlP15nAtJSpnikM/J2bOMGGIUQfsxHoxWKKAwkqf9j1Cgg1W7UvZbQfXOdwbrP+k
	 FoCj3sdF+wj151UFYyyn6fN6naqCGcPR7EsYPBwF9mkRWSoLIzJxT6xLtBGVbxM5ykQ5P
	 fvTEM0oindZUdfdUtN/r2TVxsYQVUPkYCgKkMabr+/rM/xKuamExJmgNYPfoVO2vg43D3
	 k1xFhysCEepxA1ijazg4m/D8c89TZXUcch0D3wdwyzF8vZnMN+jdK3yP6YEUdiU1ZaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="YoG4/y+o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.10
Received: from sender6-op-o10.zoho.com (sender6-op-o10.zoho.com [165.173.180.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844D0606A31A;
	Wed, 23 Dec 2026 17:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=YoG4/y+o
ARC-Seal: i=1; a=rsa-sha256; t=1798047428; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KNFvIKCicWAdrJaF0rnNokunyf0LW+2b5zUeiOG81kNk4UvwUplTqqPKd9zX6ynW8f+H+YCCRlRuBthPsa//DyJgBInvtg39hS95Jz7RE1g7nyZINHDWx89ebnovIFX6xmSaeLtAAt+FuIb4NpZ+CjSuceSyWcGj5FtWaHahdLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798047428; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SuLUroIWToFhkN7p4NniXHbPXC3m8NSg71utKwqVuQ4=; 
	b=AZ9uV2f4wSNX4y9ZqL4nZJpXveXA8n5h3n3899mztI28giW8VQACg8r+Ypetvh/nJOJg1vqFdxOtg0z4W5ZVhSjjNQ9kv0aYOVjonEgxrs9RfUFoVEBqtT8e3D3l+QKO5/E6mf0t9hi6xexbGf6NuxDEwW4Y2SdpyZUXd2n3RaY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=YoG4/y+oqd3D8xWzYwc0wDIB/qZrmT7xQBzZ6tBBvqnRIfcOlw9JmrsPW2SnRhCX/PhBeyfoTfw7LHckrkXb9Ea57Tp1dE0IxIeZv3DU5K2lAvuvcgsCKDiIwEbSbmJF+TzNuvKeKjqvitQiBzB9ufIwCc0RnXqX8kba2eQLxbA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=SuLUroIWToFhkN7p4NniXHbPXC3m8NSg71utKwqVuQ4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798047426595486.6138748701187;
	Wed, 23 Dec 2026 09:37:06 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Chia-I Wu <olvaffe@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 phone-devel@vger.kernel.org
Subject:
 Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
Date: Wed, 23 Dec 2026 18:37:02 +0100
Message-ID: <gYbDwo1gSG2OJYJqWsYcWA@collabora.com>
In-Reply-To: <20261222050216.24322-1-venkat.yadlapati@yahoo.com>
References:
 <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com>
 <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
 <20261222050216.24322-1-venkat.yadlapati@yahoo.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Tuesday, 22 December 2026 06:02:14 Central European Standard Time Venkat Yadlapati wrote:
> Hi Nicolas,
> 
> On Mon, 14 Dec 2026 13:25:54 +0100, Nicolas Frattaroli wrote:
> > Plus, I don't see how you can get -ERANGE from a read from the
> > nvmem cell.
> 
> It's new in v7.4, from the commit Chia-I found: ae35ac13e1a5 ("nvmem:
> core: reject reads and writes beyond the device size"). The driver
> registers a 4 byte device with the cell at offset 0xd8, so every read of
> it is now rejected. It isn't related to the DT. Sorry, I should have
> named that commit in the patch.
> 
> It's also queued for 7.3-stable, which has the same code here.
> 
> For v2 I'd keep the size at 4, put the cell at offset 0 and read
> GF_REG_SHADER_PRESENT in the callback, so that the rest of the shared
> memory isn't exposed. Is that OK for you, or do you prefer this version?

I'd prefer if we figured out why the meaning of the device size was
changed first. While we are the ones registering the nvmem cell here
and can play games with addresses, I'd prefer if someone from the nvmem
side can chime in on why size must now be the size of the address space.

> 
> Best regards,
> Venkat
> 




