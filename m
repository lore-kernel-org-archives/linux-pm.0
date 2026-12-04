Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364122;
	b=MJXF2jqB1GhTBmKA8Ze34BGbmtNOs7K0oKRO+mSIXiEJwfVh4vttdNqurkKxY/8bf9zq
	 1zLHbfRhH9Bk8RJHp9XunJ2DtACbKlMo3H5yiilJhBR18LEc19AXDWO79pBchSpCbdXtK
	 1FFrlm4+Pgn/0Np71CBaY9sJnmNf9/AYJVKXa0EpZ+ksuUN917/IWBgp6lsuFpn0tyxq5
	 CA+HjpMLVBKSBI/xx5Tuy7R5aO/khJ0YTmJXzBrDb6/YRSaK6MitPo9K6IJlYpWni98gc
	 iPslh8YDfBRTO+vpB2O//q9ofFaj8Lu5hOsDT2/pGsXils9mx2ILDT0aWAkdAOpIgHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
	b=s9iitGyhT2DkpmoKzHYvr1BKAqTrOkvsI3sEdw+N7DoXdgWDLVDtnmTDpU2XWDtMkNXm
	 vVUS4pCzxxu/PTBF6EiLlne5Mv5ItP211DJx+mlP4J6+ZRYhHD5zKK7rAcYls4iZfswGG
	 eXUIxAj2OfVyyUjdaF7bOWeeKdxUCu0rVcXamS0QQ1Weg6VjdcR1uU1LMowvZNnf8089d
	 /OMVN6Ts5uTsiDFTiOKth9AcDT6t1IuBlV6dKIB4c855N6YDwjrrug5Tf7AQJCM1E1e2K
	 BlrHHpShQavpbNHbjOeQM3yltYF44n8p7vdxJYU596VvqRYjGsuzGl46Z9t8hcvvZew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjlmrlW7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A2C606A32C
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 06:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A2C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjlmrlW7
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1609567c88.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 22:02:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364121; cv=none;
        d=google.com; s=arc-20260327;
        b=ilUkWuDHRYvnAr3oMgYH13G8Bq0A33y47b2ZKTQzerTmEQWlpx7h0qMxHAGF+6FcCn
         VcYrPY7jhlU/1pIE0F67lK9PRlZVIstrTB6zVuc6SlysIemvpU+URZGVxWEosxm++ewU
         zj2BccP5WS2LXmqMLISQMXRusNmpeiKPAQ7rK6hwiTsr4wpO65SsbDuuHQa23uqzdHNM
         dVsvC57bHwlYcEe8LcRbAbvOpvxQP0nfggJjyLoC1qMIcUIcyjP5vfA5Myui9NJ7c5tT
         lQgObFrnk2o/MTRQLZUcVZ5Ii8E1QOOY530kzxA6eeMcH8+DnCHMgn5AvvdrmDshDNAC
         l+lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        fh=GmSmQy6fgO87g9vzfqVofADpb7XaNP830SFb82G2l0c=;
        b=fObF2XKe9RndTDyEi66E8XVAPKT/XkGSAM561orKZfJfrzbl83kkdNqHTGCpcqYCza
         qwg8ZBi32tDo/X/TktGyBUlHPvZinIDXftBUq9UOTVQFxhuDL65i88zxEEtzYNz+Clma
         blBOl3sbZgmewKjOURXDEQiHaLJBn5jhNjD8XkFb1iU1SlLW7i2jRM3/x4s/21tOR+ge
         xZ1Oh+yPG2IUDZ/12eWi4C00oMOtGyWsPevZEDwzNpZzMYA6v6PpHnrglbROI56Ft89x
         SB+2grxtsCvuBBT11w/wO7V0EO4A1ZO7f2Onmg/qcLr+PbQVfFbEPss3EX8th8r6ToyG
         SPig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364121; x=1796968921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        b=jjlmrlW7PLuysq71GBRjCJobU/4hG/djJZhCBLqagiD5m04NVuXAr1WzkKgt7h3oDo
         kIcvnEPgFX6HLIG3bEp1oVn9gR+EUio8chM1tCs28d4g9oO9ZtQ2R3tUUlvHf06A/MP7
         xS8fhBdwmT99vzBNKs580F4sEwmI3kHyC/0+RJa8t3S7jXbGK+9YXhvOa3V2eckTKdcN
         6+/eCr4zfuvOUtPJiDoVzOHv7dw6AzEkdHlfdTxx75wbp6XK1LsHQ2l2xhB69zQtRdgC
         pHkPrRq2PkH/JBAT2kQGMKrAtc5I5nBPcFFbliBh8YLgrhLS+ycZZHkvGkeBBL1PZ3Wc
         8u7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364121; x=1796968921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        b=2hjECQIoQACAbi7ckmJeamoyuaS8uZxlJGdcS+BJI2RPttvrpp/DU3XpMptAZ/aqjw
         9UcYM5zo0XnwoBPIgGYqR39KU10dCghyQ5M8MhhheaaCibBe89UI1ZnlYJM0qMcNl0Y3
         Wo/4of/b0WGeRn1oJzCbkmlPWG4/jr0a1G+dnb/mJVULaoPYrveBPQJOqiiQ5NBVs388
         ElUcNGGVwTpo9LgWRlwl4pNwSzZKGsHISoDuv/u6I3Pe40/Sgd+uttb/iOAcLUmIPLCK
         frb6NKIFbRf1ZpIc9hDolGXNzNJyDecT+qgsHOMq/6aF24MsYgmxIDkk+cEyb6nK/fz9
         ggJQ==
X-Forwarded-Encrypted: i=1; AL+hErGsVMIXtnKSESuP64AzPabMvvO12++peF+aY4Msja1xQMzACamIGPncp2fsuElz1Nchei10V882+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8b++o7y4nRpbWA4MVl9hLJm0BmrzAx1UREpHRNtLMih+/Z2ezL
	xmfwCNPrCs9q9gRJF+9HFa+Zjwoo2epB+IBruHdEurdm3yALlPTEEPjdIkcVlrUbhD7IROcWu5P
	XP46P0GKz+76VjcV067Gf4pJWrxjU3PY=
X-Gm-Gg: AZFdTZf/sTvBsuPXvOXGpqht4jR6fcU/Ac/thbGqw4KEWVzPbSe0fpdgjALC6sut6BI
	aZ3A/gl4oASq95NtvGijzRvL/a0UWMag38jqJuLJ91dLyr7pHtyX0ijM3r7JoN4caMVZ/yTuFAI
	xHfm4/qiLjIyl1JfLcl7L3WLC3Ff4sFTOJqDFkdqLQHdHq6ceNCwnr1pqWAQz6J1MIl84bk6QVv
	aKyFrVCCBtWGjAvAKGt28hkZuIoWI0uD0WJeSLohBToqno+kbtLjUIJMr2a7yuqmTcNKtZcnoEg
	c0YHvXHqx+0hHeHN04ACDYj8+3EMcSCNomrElnPXHpD/efXY7IfK3221xi34tHu0icm/1Itz6cL
	5HIk+m0qMJj/vlOOIEZAZY3PHwnNdfPe9+zgiF3UKX0RXHBnj92vET4aTeBzN3pmSqrtRrKdJoR
	VDHB6XOBfp3otaZvRc/ojBAu8BtCdoMw==
X-Received: by 2002:a05:7300:188b:b0:387:2030:3894 with SMTP id
 5a478bee46e88-38752198ff5mr1594591eec.35.1796364120907; Thu, 03 Dec 2026
 22:02:00 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203161316.319090-1-lee@kernel.org> <20261203161316.319090-9-lee@kernel.org>
In-Reply-To: <20261203161316.319090-9-lee@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 4 Dec 2026 08:01:49 +0200
X-Gm-Features: Aa3M54obKY3rb5UOgMydiUTRltTeyp04fHQwZk0pDlX1CreMm6wR7tSoBy8_a64
Message-ID: <CAPVz0n3X-X1GE6g0kUCtQVupQus5xuJjtGhbCWPL-JCz11aPcw@mail.gmail.com>
Subject: Re: [PATCH 08/10] power: supply: cpcap-battery: Release battery info
 in cpcap_battery_update_battery_data()
To: Lee Jones <lee@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, Tony Lindgren <tony@atomide.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 3 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:14=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> cpcap_battery_update_battery_data() allocates battery info via
> power_supply_get_battery_info(), copies five integer fields, and
> returns without calling power_supply_put_battery_info().  When the
> nvmem device is absent, repeated sysfs reads invoke this helper and
> continuously leak devres allocations.
>
> Release the temporary battery info via power_supply_put_battery_info()
> before returning.
>
> Fixes: f0c8407c83a5 ("power: supply: cpcap-battery: pass static battery c=
ell data from device tree")
> Closes: https://sashiko.dev/#/bug/linux-02b35419-d9a3-425a-9d0f-1b01b1ec2=
adc
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/power/supply/cpcap-battery.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/power/supply/cpcap-battery.c b/drivers/power/supply/=
cpcap-battery.c
> index 808714c6ce95..1981d52a3ed8 100644
> --- a/drivers/power/supply/cpcap-battery.c
> +++ b/drivers/power/supply/cpcap-battery.c
> @@ -426,6 +426,8 @@ static void cpcap_battery_update_battery_data(struct =
cpcap_battery_ddata *ddata)
>         if (info->constant_charge_voltage_max_uv > 0)
>                 ddata->config.bat.constant_charge_voltage_max_uv =3D
>                         info->constant_charge_voltage_max_uv;
> +
> +       power_supply_put_battery_info(ddata->psy, info);
>  }
>
>  static void cpcap_battery_detect_battery_type(struct cpcap_battery_ddata=
 *ddata)
> --
> 2.56.1.911.g883d8bcb20-goog
>

Thank you!

Acked-by: Svyatoslav Ryhel <clamor95@gmail.com>
