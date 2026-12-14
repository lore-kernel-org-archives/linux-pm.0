Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797251173;
	b=saDe22s8RtKkZPshGOSKDys+RptYKL9aVswnjC8MVjEMndG4zVQaHpk2tHgqf4MdaZJV
	 iZnSUXfq3jjwlimqPvBxFPd/zsmq7PNWWqQZyjWImoMr6CXSyLN5jjLdwB5UoY9ptnv1C
	 +nwnKfwvvY6vTpAnddHvqcMbT36SRS5JlIVi6J2VRq87grj/Ocua2od4ZnF3/0GZhP6MZ
	 /3s7Us1xv7imGn4w4rponiKA3QTEZDtRNKcC9IXxFhagJR3Fknl5ogKA4qpkN+esO3c8u
	 pwpUES9IafU2IzAk9DWla/UyKbWwuKjXpKkWEsAWBclH2BdnOP49yS7zAUPMheKWG0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251173;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=XJi+Xea5GBLR6ad+QfdbcoHeQ7oODRZ+GBOJqblMasI=;
	b=E69gabtKkE/xnCcVSG3xjV9JyipKouP5QRlFx5hHm5U6Ob4HehSSWYjBkNygll+jw/b0
	 7VhQyESSol5ZBG7nLjrT+kMP7i9BaDj7CuZ5VxoJiui3xkgJld/SRYPZrgVUSSUMfN+DY
	 /To1ZPyHcWqvRUdd2glBvLcQ/uTfC9NrNiDzoZsIpi+Kj8MSwifd2wy2q16DL2TCIK59G
	 GEP4m3jg5F0fKV1exvSPFsCZ9eOfoAI3hEPrzLwFyX5fqu9mwN3xfMgQQ3kBQ+XrnKf7X
	 OBV493MDtEnMWuCVxuZ3ssbPvoWStcDhX8Z/aQJ4GhXb3hMMVQlHzESxe3MM61Z9W2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=VGSzRWAy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75744606A31D;
	Mon, 14 Dec 2026 12:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75744606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=VGSzRWAy
ARC-Seal: i=1; a=rsa-sha256; t=1797251162; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CEwNI6Wqtjtzgm2KQLcTOCyBkPl50XA0osL5nnyMjh1JURTkGFclmkdfXoEgk9TW55q8qH0BEKiY7SM6SaGroXZTRLzrOoFofaNZxTZHzx6BzZrKaBT3iLymd7bCIpUS+rthfgBwaTxk1t8uOSk3yLs6oUeuA9o+mE4D5h94YJ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797251162; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XJi+Xea5GBLR6ad+QfdbcoHeQ7oODRZ+GBOJqblMasI=; 
	b=b05r/Unjeuj5PEG9g/5lk/1n9WWqkRS4rhW7Q463KQaIy9AGpMvL1Nhr+T5v0ibDqn5GRe5DSS+kmO7eYYmif0bXXHeSZxWCVbBVOFfvZ1gU1xGLkgbdk7CSBc2kiFUfN+aPHKfjg//bu9Wf82NNLL3O+eh1xvb51aF1EV3cETc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=VGSzRWAyeIyWulPAEgfoR8/VYSQcEqtqZgXklZ0KIBcIja93j/5IeH5usT2TCa3AAwXRZvCMwsumTn+J3uIGNu4hlFAxvW+etTJiN73BZeljJF2OTtNlE2CoHRK42H9Vu+VfKRLdFv7/itAjqVSsXU6/FWsnf/xsWgbt9RJ1OSQ=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=XJi+Xea5GBLR6ad+QfdbcoHeQ7oODRZ+GBOJqblMasI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797251159762988.5825279971237;
	Mon, 14 Dec 2026 04:25:59 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 venkat.yadlapati@yahoo.com
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject:
 Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
Date: Mon, 14 Dec 2026 13:25:54 +0100
Message-ID: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
In-Reply-To: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com>
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com>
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

On Sunday, 13 December 2026 09:32:48 Central European Standard Time Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The nvmem device is registered with a size of 4 bytes, but its only cell,
> the shader present mask, is at offset 0xd8 of the shared memory. The
> nvmem core then refuses to read the cell with -ERANGE.

I don't see how this worked for me but wouldn't work for you, so
I'm pretty sure the difference here is that your DT is doing
something differently.

Plus, I don't see how you can get -ERANGE from a read from the
nvmem cell. nvmem_reg_read and its children don't have it,
and I don't see it in its parents either, e.g. nvmem_device_read.

So please elaborate what's going on here, because currently this
looks like a sensible-sounding but incorrect change.

> 
> Make the nvmem device cover the shared memory, as its read callback
> already expects.
> 
> Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_present as nvmem cell")
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem device,
> so panthor's read of it fails with -ERANGE.
> 
> Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.
> 
> I used an LLM-based coding assistant to help write and split this patch.
> I reviewed every change and tested it on the OnePlus Pad.
> ---
>  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> index a52e71b3912a..e6e4be81016c 100644
> --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> @@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
>  	config.dev = dev;
>  	config.read_only = true;
>  	config.priv = mfg;
> -	config.size = 4;
> +	config.size = mfg->shared_mem_size;
>  	config.word_size = 4;
>  
>  	nvdev = devm_nvmem_register(dev, &config);
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-mfg-nvmem-b155050b80d4
> 
> Best regards,
> --  
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 
> 




