Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161675;
	b=hB5uqv9zPi8gqf2r/W2bVnxApdQpezMUuV8y+AA5TTPnqmIzmBbpxIS3DI0MCW1fLp5y
	 c0gs1E1kiJit1z1FJQXGfaIUF8DaXtUEnFYN7GceZkbOU7snblxO6t/1dJNZAJBhMTBWy
	 KK4xBkPXaPBftRWl0bmerIwlkdepRtvqb7xfU6HDP2Nlk3ScqtX+Z6N/TVBN4bpKndf6t
	 MPoO4Rv7/E34TnWV1DLywhFB3KyD6trOaRB1Jr1//8nYTXn4Up5tWL/eHVuKM8FlkeYhu
	 43Dlb2JD+BsZzBWXjMlAloBKUCqPPLyDboab8ehdw6xWpS1bq4SayjbGB5hAGfWZIhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
	b=RAw57y3rIyiQGbpm1FwIMyYGJBmaBaHOYlbQ1RnO7ADZ+jImjjMn+E5eRNyTVgTnBL74
	 qUFbr14sdxD36Cs2lxNRWnJwfW7B7gHQwxfHUdwHL2dpzpa2zEY2sBpXEWesIs7MMecA7
	 Bf9yzsAPKCaZ7cJ8sE8vxoOa1c5tWEVgqZhk4au8F5G6EEUP36lz0QH1+rMg55AmQ6NxK
	 YRGTR3pNbpGvSk+68LkwMfOMI7HWm6Uatl5QjNqT3bYHXbeFF2xZ+WXvqY16c+tMyHnQX
	 kAYkj5SvAAd8/oYYkYNFhJr0+7fcTES7hSnJMEw8L6Mo4k2oCWNRvQAwvQSHHVE2rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJaN5T38;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509A6606A6B9
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 509A6606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJaN5T38
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55435ba668so377452466b.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=qJaN5T3898fhLaxUQNZhONMRazlww699UppHTxCIZtwqeNNILcYIawDy0pPyJ7eVRX
         dSIC/RJkOv+khlY5UxIr4eO5Lwh8V5OW/81uDRbH/SkFfpIw6yL+5PDda1gbRbRntSSC
         poOofZod/zrxvyIqYEgtMetv2uOL57Iluvv3yRcjXinW2Y9jsfUhpuDryl0/s9YnTyho
         UnmBNoNkOUVZ6JdoHuiWHE21UCWvV5hrA3aWAMQCYA0Wp1yQuA1xjLqsOtYOIPYA/8+T
         rIPMyEW30t2NWv+CN9fKBxcB8ZBz2Sk/e9Vfmgo2As90hs/LlFheP+zKbVvWfL3OFjHk
         cAog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tT9T6eh4gLvWCuZTE/WEcz3iIxcJ+K3MwO/CxhuzkL0=;
        b=Ai8bli+48nVM5Odwj68DU8B3RsANMUSG+PhRuW9bAr5belgXsTNSQykmVBaHzdXyvb
         LDwwFhLdfE2uSwv/TgQ5fnXTr4en+xMBHVhmL1Hw9/LSR6+t17La8Xx8qOAi04Zo9NBf
         rB8HxXIDBClGLQS/UlsokGNX6KGmPVYgGZms1bv1eb3R27JpDBljrGMSQWSYEq8XA/Tl
         lZ2zgCMLbRJbSayUng7b11AN7vjmUSTXKu3B2SUF1YlfFN4t4N0rq6DSw9QUxrbWBfWM
         LpEGLC9BpKHmUrEmu4nd7OcMSrhNwrzTCCXn3ZYZuJmBBxrR/JhwwbK8eEY0VLIAXZoF
         Sy1w==
X-Forwarded-Encrypted: i=1; AL+hErG4GmtMAibzxrrvzDo2gjysrZK4CGsh93CtjoWJhxHy3NO77bxFKC6qhiXZiluLbMSG7GR2gjNvBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4AiuSCvFNAk1h8BklD03qoeGGg/sxiHpIBjI6O+IiwO/jeNI/
	NU2XqeFRbd7YRkzQkFeLRGOhyXL7iPxgYelNd4kn271kd4YUoodfOVqj
X-Gm-Gg: AZFdTZdKVh4v8y2h4KIUa1OD3HjdYwUiRnuGwuaGbZb7FKXZ27ELgpsof9KawsomsxS
	GboguxHXvlkaTlx+tsp2mIAKPIlyLeTn3niMDIAFnThpjmzXlv5WUj++POw2vfiL3IyYmm7MIMl
	UcyjNAd3FghPjX7xqY1qFCP+00Xrt5iobvvJhTv0tDGpRKMOV2cbxGiIkjvkcANT+3FcTYx6fd9
	GizVdJM9i+XzXWOzOQkXyDGp5zabETO7rMwkmNeu0suzcaS6w5DSShuOKwKZ7oyzmyid/anXM7v
	RxLgxema7JhLM0U2ibcn+mALCIFAVcuIL4aCzrlwBWjGMOC+lAECLT8Uk+tJfK3C2dAg2kwXta/
	EkiG7otJNtjqlvfVG39AAfRc3c6MkD6XvyXhsugGwWPeMNhrjMqHvoMqgwMDx3QrlydJq/Srjq5
	N9Ujat+D5zzhm2uzV2yUUjSFjqMDXH1luvRqrY+cSV9+Gmx+MW1E6eLE5ixY7h712U8BKoqee3o
	wmdPLG8niE+vvbwcJ8kRHs2yhMfU8cVEibItErErJQMOnFzELctlOie76UlTZUw6+TUjTQYyUyt
	CND6TxjNcToqpQelGEx6w4wpqw==
X-Received: by 2002:a17:907:944c:b0:c55:8c17:379f with SMTP id a640c23a62f3a-c55ed956a3amr211557766b.2.1797161672482;
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm57297766b.47.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 09/25] bcma: scan: Skip cores with slave port at address 0
Date: Sun, 13 Dec 2026 12:33:44 +0100
Message-ID: <20261213113411.2139181-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus core 0x090 (UBUS bridge) has slave port 0 at
address 0 with size 0x84000000. This is the path into the SoC address
space, not a register block, and no bridge descriptor follows. bcma
stopped the whole scan with -EILSEQ there. Skip such a core instead.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index f764e7d1c573..7c4dbac4206d 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -393,10 +393,20 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
 	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+		bool zero = tmp == 0;
+
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
 		if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+			/*
+			 * A slave port at address 0 is not a register
+			 * block (e.g. the BCM47622 UBUS bridge), skip it.
+			 */
+			if (zero) {
+				bcma_erom_skip_component(bus, eromptr);
+				return -ENXIO;
+			}
 			return -EILSEQ;
 		} else {
 			bcma_info(bus, "Bridge found\n");
-- 
2.56.1

