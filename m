Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290160;
	b=FzCxz3sY9AW6dRsqcvaeTQAngjR04/2pzeqL1iZJQIe5ibGFAgIx6hhBNdtYAcaazc31
	 7ckg8jginiVzg99zJ1A7pPuFPOBQEZdtiHOql5rEZVW+l09ZBLB2kkntl1MnvE3AbWajw
	 j3pWUxWDSP7BLzAppqEJho3v7vvr3UF3TyeYfc2Q8kUPSGzik2drIBj0Sz22HQCsaVSk0
	 obMSRTPc248BWdUxVl6fhyGXyrTpI35qxYKD4XIZAWEHAUWn8CjrgxS/bngj9w9may39Q
	 jZYpmGpSkqv7dORHiUDCipMkHZaIU6k49Enmyj31iaJibZmRKDGVb4S7q+LzW8jVPDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290160;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=x1cFqVXXKY8rArwZ2N5xaky0iISt2eLNiTHi64bBy4k=;
	b=o8nZ69CaQSvdS6tSbhNaYQYP8MRT4PKdBciR2x4mA8TRK8Zkr7zhBnBM3Ebg874C8f/D
	 zGni2wILiG/EC3qIRTJhnCFx2XeWV+FLTGJqyUMJ8+QILVpREGck85yeOqWg0D+30rpmx
	 X5PbRlK9Aa3gVnpLFvvfDdTdgrDejs5sBKAwwgdiHnEEidf/RYFMW2gnO+2P6aJovPrMs
	 FP3vSeX+5kKxudbM0T7JZ4RTaBhuHAcYK/0i4BmZJf8C28SxzpeB/PjQyAQN4meki6Dr5
	 mrJh/yxZuqA1lrF9e4PysXcWSmtzQ45nrfziHbIg0LraPZj9OcH0XAOiOcDDIlrCUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Cc2RYYek;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12434606A336
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 13:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12434606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Cc2RYYek
DKIM2-Signature:  i=1; m=1; t=1798290157;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:gxnUwoV58YOgkNcs2doNWY2lDQKl
   pXWZPcpmaWFKHtswGWM7l70f0B8rntBxHvx6F1RurAb/1ReYN70QQVjbghvpc7umBzFC6001MPy
   5Sn42TmZUR5ckImoJrlGbEJKbpFjnyiR5tS2xaOHduM4zuj+VhzrWiw1D2dojmE/ADpiv7OS7Ee
   PKS3TifThbitsBWF3EPE9OGIqkStHJksFjboLNt2A8YzEn/1G5Y5CktEUbtQxyaPyvtURkxby4/
   TtnSdEcqNbP6aRq1mZ0WU51Wbs0DB7yzzvxAjk/ZFUdS1DCYaN7Tfnes51aP+ZcfJpZ0N6WClzE
   SYE4G7fZZm+7Fw==;
Message-Instance:  m=1;
 h=sha256:
   SpVYBrBqCNq8y/GHE59L4jeuFIpQjHEHiEWHHgUZ2zc=:
   K1GOim9Tfeqmhhhs72HUfE0xkM8ukg2jGYzdC0gzj0g=,
  sha512:
   TNxGWx6FIgl+fbat52rOFVhW5KBzW5PYMIE+6CGuwoBBe/KiY+ehn/Sp5fhh1ydOnA6mpjaGnPFz779Nip9gqw==:
   PWCiz64MZGgxXtgHt4jnCOKaLcr4FxO8Mj2eLxegk2GT0gPP6UU1D288wIYOku1MTx3sa2sBzcwEhbBkRR7VXw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798290142; x=1798894942; i=markus.elfring@web.de;
	bh=x1cFqVXXKY8rArwZ2N5xaky0iISt2eLNiTHi64bBy4k=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Cc2RYYekMabh1m2a6lEe3ldAxPXYYovZ3jIhHErV53cj/ac/72BuKAtguQ6dUqje
	 YmMfP1UwoIo+BamM/xfY3hEXym1hflOfSpCX1Q/i7y8o4BQ49dgHYe/dyrPkKokYa
	 FMuXELr7+xp6XRHQ6Vv05dr+VXHnUIAltaF/JIS6kotBsSbdbM/lkhN3ZRO6A6ZT5
	 LmbgF2TU9ilzcwy41/Qz7f6iXdwzDeJ5nE6WaD20fqKdUFm2ZXBVMkon3fMG4Io0x
	 e3jP2OsNQ/krV3x8lnARdBeGylocaTmY8DRc75W9OIyVsvcntMmeew0oCSasCZM/g
	 kEgj17Yp3CmgCnH5aA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MZjET-1xsjfd0EcB-00Vs0j; Sat, 26
 Dec 2026 14:02:22 +0100
Message-ID: <26403a13-f46d-49e7-90ac-1718636444b7@web.de>
Date: Sat, 26 Dec 2026 14:02:19 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jiang Tianyou <jiangtianyou189@gmail.com>, linux-pm@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
 Chanwoo Choi <cw00.choi@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Lee Jones <lee@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>
References: <20261226-power-supply-max77843-charger-v4-1-3ed918e7fe64@gmail.com>
Subject: Re: [PATCH v4 1/5] extcon: max77843: Drain MUIC work before releasing
 the IRQ domain
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261226-power-supply-max77843-charger-v4-1-3ed918e7fe64@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ZfSmpR+9WxvkceheAYFMV9Cng7eKxHVulnF8oOpNw89kt7SEUNz
 XWGQcsTPZSswWn/Z7qj7JIseEYJERhkcYPlQbqAaEzBnQC0iKMXrGIk/vQRiAk/gQLYxqbv
 FDFpvu/BRJM4nTbg6bJx1N9bXDhIbPQYmlAmsg3MvHvbMsHftr3I00YszKAl42THjAsVINZ
 7e1B1OQpfdbjvvdIUNEvg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:dtu0WXcXuDE=;u4fEohxAGdHwm/u7++eFm4jU5g7
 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
 JXWKSQgEpGKpEhRrK8yo2VzM

=E2=80=A6
> +++ b/drivers/extcon/extcon-max77843.c
=E2=80=A6
> @@ -628,31 +633,45 @@ static void max77843_muic_irq_work(struct work_str=
uct *work)
=E2=80=A6
>  	int ret =3D 0;
> =20
>  	mutex_lock(&info->mutex);
> =20
> +	scoped_guard(spinlock_irqsave, &info->irq_lock) {
=E2=80=A6

Can further lock guards become applicable here?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus
