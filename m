Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150770;
	b=R5jDXGpokqbdbPDBLL51J6oUtrbsbp4djQLrwER9V7/tdbIZ8qzYHK/8H+vUYdUwV1sz
	 cmpKbSEqpLxsAwhXA7JTc6x2PGlvs6vYNv2usGyKOWpNLFJLAkfjaiKldrpBEJqJpedOT
	 b09EUQpoB+U0E8oABETstvq8Z40Ih5E8Pb8aY9KQG+K9zh4aiN9AFLp8Qz6mPrsHccWyL
	 VIiKTulZTpxoPZYL/DcQH8z9wTnn/5MCXN5NLHlv5Zfzkv82SzssUbqYBPeDnhGP4hdrY
	 lDayZJPHvT6w1fwci/jtlP54c8fJdj10F10L+PMtHq2/D+XckpU9k4dzBl0Yet1lhcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150770;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PGmjEjIt2BpIplyLWR4EgGLuDrYZG7Kkip7QrqdcJtE=;
	b=4e4/GxylXqhBv3WSjxP4HHERHx46Huod7Gp8rDGxqmU/qk4tA6TCdPQh3pcxz33cnG9s
	 k7wkYUc5sLBVq08gOBSKCEzOcfEvzptUkYFH0Ta/A5FBZnQfBmGCiWqd0EDzRdNIESgjY
	 iwU8NIynBGVDgnBhGbOpYlLFTdVHDBTSRfaE8AzVrys05Xs2xq3FTTwUf785V79rOdeft
	 MqH51KLTtBmvCNLyHqDfJ0sq0M4yaLpEfVQCjhkO9r11lPvq14Jj7kfBBq9nFHcOBM9GA
	 /U1Bu5Z9ZCFrLnTUYlb9bQ58uPdll4VEtpzPzKb1eMQOaZFdDugClB2wL6UuIEUMXZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yz465NZ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A31606A31D;
	Sun, 13 Dec 2026 08:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yz465NZ1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150770;
	b=cR/vLSnQGTn6Uww6vuXoxhEWnzi7QqLcd3eK9eRXFHZrWOtmwoktNGl95mVXEflM9m6s
	 cCzteFAQYDyn5w4ySInH4u4aP0V+xZi9iGrNq2TV1HKMO2pOaIvrvwbGOwLB8Hc5XAyuj
	 oY7eEfN3Ix46Lquere+/0dLnn5rkgAw4xEmxwwNTd2abwHIzsb5d0R1I+jJN4LmgA4cdO
	 lTyAW7hRMh4yz/nz6qi1pnxGJdzVR/Z34qvMwr0AWCja0974nFATP6lIJSd/28mPepPJI
	 ZbOwierCPiVw97dcwZicb04UAwPtEEVGlQTuMBJqdZfOcxqLoMFncrNxBCXKxTdhPEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150770;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PGmjEjIt2BpIplyLWR4EgGLuDrYZG7Kkip7QrqdcJtE=;
	b=e6V17+eZlcSL9nMRw6+Jce5KlS1wS/tgkeo1YjrvJQQNawH1JmqkjPC6XzqqFNozqjeR
	 jhk/1+pfIBW/nIPFovUw3yldkPPqrJqUrEPClAb1uz1X/KblYOHCxLRVFb16WPX5DX9fm
	 k6/vZXSQ/f0MFY0RQIb7RVheoZFokb4SVP/vIiNiNb57QZaxt+6rG5hi13TY/e2BVjWxY
	 ExWJB+VYwDU3zxE72HREjLTvHNh5oxoEXYxs0jqbFk/pPXXn/VrAMKGIhZ4GYBuZ4enlg
	 fkDAPkRpxN+71513n4QtfCCJelpBcoUphcmyla2Y/lmwQhwGcSq/R9+G3fiiX06Mxig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81E451F00936;
	Sun, 13 Dec 2026 08:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150770;
	bh=PGmjEjIt2BpIplyLWR4EgGLuDrYZG7Kkip7QrqdcJtE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Yz465NZ1PUtMBpOdflvXXNuEIhrDcgCkf9vE945yWeNhBGpPUPOJinIdSqVN80syV
	 G6HKoWN+tw2iLky9RZhhbuV0KAQo4tCdBiFDoOTYCLHUVwHFB24Dg53rlmQrPcqTKm
	 ksGy5quUUCG3Mbr6NxDihofZFKPi+zEaEZq8Tloz2DCSci+N7WISI/nPCHwWR8Bpoo
	 DIaCsY9N8pkThDn+xWJQn6gAG3hi+vPGia0lkCa9xIRVMvK9rnjKIZpXzreGlI8zxu
	 dVYVBWJ5mud7QxpfR5s7uENUmFls8oWZ18NLeV/mzzBLhoqkDSoh2Wla+X+NrufuyA
	 xKuHFB4Le+xvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D374453277;
	Sun, 13 Dec 2026 08:32:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:02:48 +0530
Subject: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem
 device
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
Message-Id: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBTG8VfRuXZqG5O8ilwYB0dttCEl7264/
 NX3/S8I5JkCVMkFng4OvLgImSbQTa0bCbmPBiVUIZXMsH3naIcR3WHJopFaCy1MKfoc4mv1NPD
 5Fevmd9jNTN32ZuC+H53BtVFzAAAA
X-Change-ID: 20261213-aries-mfg-nvmem-b155050b80d4
To: Ulf Hansson <ulfh@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150767; l=1605;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=yTFVyAgwDqf1IiMSwgKACLt8KvhMYXQJDOHnSIqc+38=;
 b=h+r1s1/8nyg8DY5+DFuE2eQ3Jfvtyr/RrTnqcyh8cT8XSs5/QVqtF0tyo29AzNQxUlrTG5Sct
 3EVn+hvMjeHCHYmnbsEdGV9THZ4S8rbsMv9ZK0iRt6G92CHI9eByc0a
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The nvmem device is registered with a size of 4 bytes, but its only cell,
the shader present mask, is at offset 0xd8 of the shared memory. The
nvmem core then refuses to read the cell with -ERANGE.

Make the nvmem device cover the shared memory, as its read callback
already expects.

Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_present as nvmem cell")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem device,
so panthor's read of it fails with -ERANGE.

Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.

I used an LLM-based coding assistant to help write and split this patch.
I reviewed every change and tested it on the OnePlus Pad.
---
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index a52e71b3912a..e6e4be81016c 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
 	config.dev = dev;
 	config.read_only = true;
 	config.priv = mfg;
-	config.size = 4;
+	config.size = mfg->shared_mem_size;
 	config.word_size = 4;
 
 	nvdev = devm_nvmem_register(dev, &config);

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-mfg-nvmem-b155050b80d4

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


