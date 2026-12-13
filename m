Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150892;
	b=dGbuhKGZU9Ssd3VL/99jooACTHofokv0LIlIceaEnuUhyKmRRPde8r6xJswB7emOHCe7
	 xL+V9NoKeWHlIiQDgFUIXUwjBCMPQC3z3XUF4HK4ZSa+vfSoQpFuP+p94sbpwqiLbFWvH
	 3A411PY8aAuv9+t9Cb7J7LVRMR8OKH9eu4RrRwfd3u6dZjIQGT+lrlhPc22+l8XsJoOGR
	 0NTGJlOtqkmTASSX+7cb/cDee+eIeoNyj6R3CiQK84aMZ5LsDspwIeDiMb6P6uSiqYly5
	 3/j3pHI5qLb64e1HU+WvYePz6eIwdfRIXRV5/kpdM52F2yZ3oKVbS1DFE+vDLr9yvCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150892;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fheySRET3ctYKQFVOYZVepGTfxLoh/AVPd8NZOdd2aY=;
	b=q9jqZY7gVU1GoJpVX+urJSeqGE3gGvrPYmD9VHsrbVtpXYHkJ2gxGE5ZnMr/rq+7SFrY
	 DIfdS+8FZu5KpdxT76sPOkpXicxQB64HkHLaTtz8OZfoKzVs7C0x8rkuSWOTg8NKjzxpT
	 9HaR6HkuYsIXxUvZ0ID7Jc9sXqV9bAkBcmzA4WQDHTnZQsqXTiCTEX1n7VWBVNg6Bs7Fl
	 2sGe4ij4B0IJj+N0a6modevCsBWQ5edLFVaghsXAsHMTQHQTdTGjT70nwGgl2UFQGJtVl
	 jKIKUFXLTexaMrKtIExxLqwaufz/YX2aWWkPsS+cE8YZPHt0+mbKzTHO9da69NAzgYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4aTUxZC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F030B606E40D;
	Sun, 13 Dec 2026 08:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4aTUxZC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150891;
	b=3nxawJhBvreFJ/6ppgPUy35e1cEB4e1KBYtaujemwNGOvF/3RFeYrQGIbz/KScRCJVnB
	 xRFJTa0kJT9DqAzVGno9lTwdQAlVZ+TIfOj2O02trshGQmAMdUJGwPA7gaTLNyHlMQOP+
	 t6ISTRAkPIhLmVQDtjAuaHEGoTCM1Zxh1V4hw/kOcLxTyq18JxnNVJ25iO6U/aZ1CxmMo
	 ockzZPzbKOU7j7+AVz2q01HmSeQiED+7+QNsPqG5HQu2L8yIKzr3v/WGRR6NYOwfKJ2e3
	 yfuE0+lIWGW9TxCBm2EMOJFdPkFZ7WOo50X2E9AWXt2NNJCt3P49XRN4lZDE0GH3vaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150891;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fheySRET3ctYKQFVOYZVepGTfxLoh/AVPd8NZOdd2aY=;
	b=tfDYGhDD0KTUrQlFS9r9PIBAF4DIeYHSad5JE1PtsUKHMc6Ivff+F8hNbsKWT7+FqsyW
	 LntBDHgf0r4kCAhXpARqxuqV6PjUMyRDDvKerz20CfOyXqFa4ilXRIEkHKqnc/GamxZS2
	 WJg4HznimiOek+KTD+NvphO7XmdtCV0eUKs6YaydYYteg1zo8gQ2KfB0X42Rs9fMbmtC9
	 Y6I6QL4RlHmr2teusvlU0+3EJsgKh4CTqceGyThGplgPNNWSOLA/+hasffWsH1PUZC1u7
	 HH7o+FerUcul0+p1MMDeklXwqUJb+muXKfSd9yAcig4iiHAuxaEkk/un5JTLL7SwCww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FE241F01D76;
	Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150891;
	bh=fheySRET3ctYKQFVOYZVepGTfxLoh/AVPd8NZOdd2aY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=R4aTUxZCJgYZ+ov6nDiy1mECXn6OLbZ18691malUYT4GxtuAiqWwjmQ9IDEFw4CAl
	 MPH4ydGQlYin8qefVqFRmNBrIMAfWtoyGmqbc45GkwgADaKksLmtznpmIfHkjXT6hK
	 AMXT+USALmWjn1LPWhRrIJD5286NzmRR/AIKvUQ0ZtPPTLLihBDeChWtKqxqOByN8u
	 zzYy5EjXxlX4/0+ucU0PAogJs5WCDqkdwwG4IAIodpbom52D3RdGfZbI26thQVO2zB
	 Eu4TUY6ZENt/QI6IyGpfVxFARy7+Y38OoDSvvJw/OoocnjX7ae5w8uGMHHwwJ0bkF/
	 Iqaps8DtOgp4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AABB353317;
	Sun, 13 Dec 2026 08:34:39 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/6] Add the MediaTek MT6983 GPU
Date: Sun, 13 Dec 2026 14:04:37 +0530
Message-Id: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqAIBBA4avErBPUqLCrRIt+RpsWJpoRRHdPa
 /nB490Q0BMG6IobPJ4UaLcJoixgXkdrkNGSDJLLRkhRsTHnzLjIlKok11zXbcsh9c6jput79cP
 vEKcN5yMP4HleOFBriG0AAAA=
X-Change-ID: 20261213-aries-gpu-99320f0f5770
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150878; l=1454;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=PUHcVSQcxX9YxNJ4PBmfIcXFTbGNpx353TjKhoKZRgQ=;
 b=LxHtJE2nUwGGZFhSMasmqrlYolzMnxko0VIC/7ABYPNNXmlIY2eiYxA+7GxjAgOtwiJ8+EFae
 I+DIrS1oZ65AkVH2w6twzjM65mQI9Okq8/bCGrhiKeCIWdXnMAWUtRs
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the Mali-G710 of the MediaTek MT6983 (Dimensity 9000) to the
mtk-mfg power domain and GPUEB mailbox drivers. The MT6983 runs an older
GPUEB firmware with another IPI ABI and shared memory layout, which is
moved into the variant data first.

Tested with panthor on the OnePlus Pad (Mesa needs the G710 id).

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (6):
      dt-bindings: gpu: mali-valhall-csf: Add MT6983
      dt-bindings: mailbox: mediatek,mt8196-gpueb-mbox: Add MT6983
      dt-bindings: power: mediatek,mt8196-gpufreq: Add MT6983
      mailbox: mtk-gpueb: Add MT6983
      pmdomain: mediatek: mtk-mfg: Move the firmware ABI to the variant
      pmdomain: mediatek: mtk-mfg: Add MT6983

 .../bindings/gpu/arm,mali-valhall-csf.yaml         |   5 +-
 .../mailbox/mediatek,mt8196-gpueb-mbox.yaml        |  15 +-
 .../bindings/power/mediatek,mt8196-gpufreq.yaml    |  84 ++++--
 drivers/mailbox/mtk-gpueb-mailbox.c                |  26 +-
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 322 +++++++++++++++++++--
 5 files changed, 409 insertions(+), 43 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-gpu-99320f0f5770

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


