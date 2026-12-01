Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135837;
	b=EyKt7xP4tdGidTFNOB5ZMfFvDoMeQgRQLxgFI3P0oa93dQovZb8l3OtaYhWCjDmA8LWZ
	 jRY5Ss1LSJFElI9vnoPzPn49vcVCyNT1Y3oSmUI6dVHNJ+KCCu0Db7dQJYBgt4d+PiYh1
	 UVWYHpQvWsUzFWfgcC9r+w16Eumbj5kE1Filfr2OYeYhiZp/22YhPHyyERD91Xqin74nG
	 3SdAOE7odknLunutry4UprQ1dtbXSBx57gZdhE4cXcTRvklxM/rw4dywfM6kTPiJ2bX7B
	 Qv2QW+8dZn87B1cewxYMbkDLkdVPcRl25TaZzgC7W7IcA6hFjlZPugZw+BdLGUrFogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135837;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=fCL3NPKIBz40CyY6PnJeT5Ud3bfyUm+CSLyL+Qb8+QA=;
	b=dmfAys4mXCqwPwtYS8+8GduTCVIgzFjIWa2jczLuOlPzphqQ8btxFuQbYghivM2l5ya0
	 nLLTWUM8jtiAIvaLESeey5zTctN+AWCyu8+mXkQIS2fA4lRM3w5I2+PVoEPAq1J+9C77L
	 Dh/DdR6HkadxCKseUVaWTC81Muyz1jWwx63PmHqMWh8oncTQURe6gfoR6GTc+smfJ5Pdz
	 YyaiGE8r9DqOA0wKE2COq7Y9qtykPIGUjQbS7R1+IVoU8OUA22028ZdthhqXA60nnZ2R7
	 S7mY2ogvgqs8NdAXoXLEp9lNu7+9/gWvwitHvcN3nEQvWpVQ439VNKf5saV3naDHL6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=rTZ9tYwV;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E8F606A33D
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E8F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=rTZ9tYwV
DKIM2-Signature:  i=1; m=1; t=1796135834;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:pYQJ/QyGV+tIXq8TS856d0Z0+Twy
   fjSasTPobM4HEs46Hudyv4zKbixOFHNtLbMgpEK77zsNPKfqgMmX5/04Fi7XtbR+J49I9oToDdj
   6jcCQ2mXobGFFTRKEPsHBiX2265W6FhNdfbfAAAwzmVn4rrTgqLhxzammBubMSUIqTxezwhrIY7
   L4F43OniAeitUSd7NdYbMTdg977kemkHmGpYTHqmiGyThJhVLIUlzQE7ZkA5CS9RP5KYlxDADBj
   HoYNh1RNne9N9LQtut80mwXL12fMJNzPOZuzk2C/dPFjCPX/ZZtuJBFshP8EBPBtL3VZ+AM7GXk
   l3wl39MUdQaGYQ==;
Message-Instance:  m=1;
 h=sha256:
   jahRSkurS3TIVqLwePwQYyGBPJmgbifMs1QMdpmryE8=:
   LsyBgXIYDU+0MsxoZXzsCiIuqhVw2yl5OShXdhLKT2U=,
  sha512:
   /Qzkeq0F2Z1lDlJ/1t7kQClR2wZL894DtnDHxyHU9ifaecKk3X3RqnS9jI0ZE8MleHIXtarA2Vw0MsUkWwlF7g==:
   /0JfFLr5+nF1lT95ZBAjUAlIDECoXT802K0TnoS0ZKtLoZFQAmunfMcEjIzrgoqs//gfd7ZWErhWEIFzuRIZgA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135826; x=1796740626; i=w_armin@gmx.de;
	bh=fCL3NPKIBz40CyY6PnJeT5Ud3bfyUm+CSLyL+Qb8+QA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=rTZ9tYwVFsEZH7BF3wJgo/qjref0zZ0C7TLzsI0Xxjt4EJlCAowSV648LpbhYzdp
	 pocm2Hj9CMbyKg6shO4KCRCKFBMkAsvo1HVPcZOc1FS1NeVgJYmNlpC1eryrI89M9
	 0Yjr955KoT1etRKYndMW0zzp9J/Y/9N9oISI5WrTyDbFd7H42psKNjWL+MZDkdk6F
	 cNTeN0SxwfJ6rvyGI/0jiEks08vxEUbBB6ClU6wKaFNhOcmLKhv51Th964j6WXrg1
	 f7CAo7fIrccrnC/AwUnyEO/tvX2rK5WgOKETynbjjfVymMDdrG3XcunVkQPT5wHtl
	 2+ZlhAg0Mnyd+KT1qg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MNbp3-1xrpP706sl-00Wpm4; Tue, 01
 Dec 2026 15:37:06 +0100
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
Subject: [PATCH v3 2/9] power: supply: Enable struct power_supply_ext to be construct dynamically
Date: Tue,  1 Dec 2026 15:34:38 +0100
Message-ID: <20261201143645.312632-3-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:yWZxfnSk8hP8Yd+Dk2emluPyzzO+Nq1Ncw7RSRmw2l3tAqrFX8c
 4b90XG5Ukz6TGZtjcl+3fxuWNeuwVQKbrUVp93yqNnAlbW0EKFRf+R3IiuDs/akySjh79TR
 KMXamgYGAcyunMl2TFBHj9aQVIsq5cKRbmOz5ZLFgA40Y8Wtemqk2MpIL0D+9GdYEtHEnWH
 a6Z9WZn+RCasU5HQwn7kw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+jS+GYYv6K4=;ZU/qKiWgWpyKvzZgEEeKs2Ffi46
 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

Providers of power supply extensions currently cannot construct them
dynamically because the pointer to the name string is declared as
being const, even when the remaining members of
struct power_supply_ext are not declared as being const.

Remove this pointless restriction to allow providers to dynamically
construct power supply extensions.

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 include/linux/power_supply.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
index 73bcb127d0fc..a0cabc139298 100644
=2D-- a/include/linux/power_supply.h
+++ b/include/linux/power_supply.h
@@ -318,7 +318,7 @@ struct power_supply_desc {
 };
=20
 struct power_supply_ext {
-	const char *const name;
+	const char *name;
 	u8 charge_behaviours;
 	u32 charge_types;
 	const enum power_supply_property *properties;
=2D-=20
2.56.1

