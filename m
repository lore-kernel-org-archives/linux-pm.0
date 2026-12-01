Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135870;
	b=AZCHVxlU+JN2+846uLQDEppp962N3BOdu0h7d/zCW8rfNurxdiNPK7qpjxBVvdX2wM7y
	 ozK4Qg1G+KNFciCGILZv466532V+iT+Fo/ujQwxu5xFJwbxgnY1xKRyX8VBBzeEGvaSvH
	 QH3r4Nx4Mq+JAhgu0yMLdmbQ4dOe9K5JYs5A2MWCsD1KuSOpuc65YYT4ZpQeI5AMgzuXS
	 PybaABEnJwColf9l4Jh43qyqx6tDdzpKCGjNhwssVoW0/lyhceU74AWTfx/CUyBmSyKsw
	 UY9gC/wixzyHUQoCbfufug4JwnBARXTnt67Aq9BtjGKjYXFCObfPDbl1VNeQdV2pCIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135870;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=+d17mHlXyanNyzLj0yWEL2js9jjmnbVNvamODxRf2pU=;
	b=x9kMkytR0YUqYmyDAQ7PeUpUV16aJu4qB3gcHRMQqeJLQroUajdYMK8j1hTIKp4QlF8p
	 p6Jyul9ijaDTyd0mEwh1fwtFQiS8ShVR4j+7r83psQDx0jaIc4c0WUZXx9M84D8e5L9ay
	 X2xZMnKP55muyd+zVXqVRysoxNElaQXOrB6Lbw2gn9cMeYikVfLMjT/PnpuDkfzxm/wtB
	 Ot3G12so8H3Q53I38fM2liywx+F/rpa7605ABx3ZzvNzoWd7g44XsaHwt90paL9Ix6Ed5
	 FYlGInH2casEHDv60jKDkOHSQVMSlkubSPNQzfpLRwLuKraWwaMW9HDoiQj+caurnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=AoAtBtti;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA0A606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA0A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=AoAtBtti
DKIM2-Signature:  i=1; m=1; t=1796135867;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:Cek+07q91bBvpqx0enfUypOL7W4K
   4j7mXBu3rhaqEhDgFybSlnSfriuYx5ZEDj/ZOwnwLK8euCnz9eC95Htg/H5iu1RC7kRMkZBm+sl
   VrHBtRLxJkFT7AblT+hQDb9v1gtx73Odm+w8VFeV/s8qSDb27IUlmEHQLeH3Y7Pvd5PYJBa1V61
   3Er+0YtNyGN/OcN93j6678sq6E36ZAlYH6MWvCp7oTTgfsGHUC3dpPH/738duzdPy33RrNtEz6+
   RCzRSliMDyyKxVjayzTySE2rUQ2IytcWhep/PiR5CJJurZNl2Q+mfJeBhfnEWgyGKTwCTcOxSZb
   Q167731chA8EEg==;
Message-Instance:  m=1;
 h=sha256:
   wsNAxoyCu1Fmof+aLxsfR2u0jgKtiXbVXJLYDdku6jA=:
   rUfHi1a+i91bYuZjCLG9rYJej40XC9/zAm8lpDfROZk=,
  sha512:
   bMElBhjLCXx/XOO7vqk32pG/jdlU290QRNg54VkKqjS+OWSVa6zgxxV7QzMS/wSk/9Q9f4zecJ8ukhYAFkorFw==:
   y6oOfJ7uWvFiZwV1YWqaSlcI1ATHVxzqhHVEE1vC9EPUVU2IJIQTbeLJX4ZhG4VrTXt3Y1bPD2U4ZRJiE+r6lA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135835; x=1796740635; i=w_armin@gmx.de;
	bh=+d17mHlXyanNyzLj0yWEL2js9jjmnbVNvamODxRf2pU=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=AoAtBttif7WqdLhqNvfsxUVd7zYsZ+rUKX8jzSQXZODLaU6uqw51zIZnleRWa5E5
	 YvIugKI30GqBU+huFvBvl0KLFrQfN5/YAdYmOo6smdiAF7t0G+fM88DC+ORuE+z69
	 xrsyZPzhtoxsyVACVFAPWWTjrypt7aaX0Cs1JPcKxMZffXCdOb0eFfyr+Mxp586Ev
	 dlqZQYXeVuvveeYQS/OFsD9e0Sr7tk/KSq1W9D3W+Mj4wZa3tZJY1msqcsq3SsGLO
	 hI2k7MFicTwDA+4JsFahE6eOWM+/VNnmU7ZiPXXInqK3aU/0EfS9t8HFEc2AcofT3
	 5EbinB88uDLEbYo5oA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N33Il-1yUnOp3cE9-00rHQV; Tue, 01
 Dec 2026 15:37:14 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bifangknt@qq.com,
	nicokessler@icloud.com,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	wse@tuxedocomputers.com
Subject: [PATCH v3 9/9] platform/x86: uniwill-laptop: Add support for XMG EVO 14 (E25)
Date: Tue,  1 Dec 2026 15:34:45 +0100
Message-ID: <20261201143645.312632-10-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201143645.312632-1-W_Armin@gmx.de>
References: <20261201143645.312632-1-W_Armin@gmx.de>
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
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:PowLSaKE7Smx3jY6qAfnbyuf18jpYW596WwMlZ9manpJr9FhRV+
 3Ro4mUW24EwY0psb0OFSHbdx1zqcLwsviiFliZT8y98RsjRT3fSsY6Y52zT4hpr6Ao5xdLe
 uQzwiGo4WsobY32IwyFpyZMKgxIrpDeQ2WEe3IwZT7TI3WPTnOkQA+0vYqj9KdQiqVOisQs
 SJ1gSPj/x8urMVxHdbI0Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:qED7IRS28Vk=;Ncbmov292KlRXrrxJ8F+BxLLx0z
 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

The XMG EVO 14 (E25) uses the same board as the TUXEDO InfinityBook
Pro 14 Gen10 AMD, but contains a different manufacturer string.

Add the necessary DMI entry.

Reported-by: Nico Kessler <nicokessler@icloud.com>
Closes: https://lore.kernel.org/platform-driver-x86/7FEA1980-AFC6-4A6C-84E=
1-E820B7E6CF3C@icloud.com
Tested-by: Nico Kessler <nicokessler@icloud.com>
Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/platform/x86/uniwill/uniwill-acpi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platfor=
m/x86/uniwill/uniwill-acpi.c
index 44163d31537a..e2a6a704e942 100644
=2D-- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -3214,6 +3214,14 @@ static const struct dmi_system_id uniwill_dmi_table=
[] __initconst =3D {
 		},
 		.driver_data =3D &lapqc71a_lapqc71b_descriptor,
 	},
+	{
+		.ident =3D "XMG EVO 14 (E25)",
+		.matches =3D {
+			DMI_MATCH(DMI_SYS_VENDOR, "SchenkerTechnologiesGmbH"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "XxKK4NAx_XxSP4NAx"),
+		},
+		.driver_data =3D &gxxhrxx_gxxmrxx_xxxx4nxx_descriptor,
+	},
 	{
 		.ident =3D "Avell A60 MUV",
 		.matches =3D {
=2D-=20
2.56.1

