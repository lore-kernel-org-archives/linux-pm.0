Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409976;
	b=rSVWMQK4TZDH4uUMcFFWLA0tcXVP5NKJt3SU4gee177hVta0dCgKFPI9p5vs9aKlN+Mp
	 kEJFtU1vGGdnZc50f1l0CtEzIV8bBsIUZUt/OMs5g4rmTrcN3Krimu04yLUeisuLRE7Vr
	 lGBbRNk00A+0ZeaL5gN0EQWio1k6gsVb8wSRmJTvlfYMrc862YwM+aCOEqoKsDUnsfypJ
	 r49Z0UFvjRFIu1OzxeDfkGwiEBc1L1+QWUlHBnlKLZRGhWAB/MTe8mycZXPzVmgJqtSPg
	 866kKOF3K2NecL73ZhBR4MNpCHBfi6vKIKM2m/q0m+qYo1s1O5X3NIgbgZJ+bYbbOYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
	b=cAzGdmrEiVNP61QTQNnMCRmnxHjho9Qp6rkfmMIdbXLtZRR1pd852qmfswgwjByKY7CX
	 +x7/y5QkXA2QZSyGJlZvcO93Lifp0aoQ4kRHMNggVJi6wGS7JdhYRILLEJJYwG1tZZ2FT
	 jRAw+8urrIDhtv/OI4faPgflTvlotON+4dlFZHmpPIl4/XMWB+q5Il7tHiMGuBtzTdoxt
	 V+AyauhC+nuLgeB9NxVmB0WSPqGmeh3BJfS3mrJ6WRAOi+EUf+qxwTQBGCpbRCgj+rQt4
	 FeDG2edfhi+GZma3Z8uTCBaO3HldnYAzJUNEUJWpJ6HZyWYDXgRmMbPxq4bbhLgofbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=R9DgdiFO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3DB606A322
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 08:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=R9DgdiFO
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so2117104c88.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 00:32:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409975; cv=none;
        d=google.com; s=arc-20260327;
        b=f9kbpPDZR+NiTxzPc5CzrjrFsR7YwJfNWslosmVXJeylKu2nWHmUu0z2I7ovY1HJ7g
         iWJ3p8k45xkb1B+nQEKWrRKzeSW3DAdv1MrRHsgUlNmeFwopcBV0xcMN41CTha8RmlBm
         7fRMBMmOlsf0kKeIhRuetjIE1x1BtuQywyfjcOq6gzulMSGUWUmDKC/v9E0PlojlnVJb
         Y2IWNHWN7PCgszVMA/0C6aYxzg3lqs1rM41ZJzYoUldHN2pslJpIzaPmhec60oNWsBT3
         wom1A0/NsvedCdSjyjJ8uJv9iX66lsFdxgVzONepmHIb1L64eylziyIP+EhQCdosyCsr
         IoEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        fh=bd2qeBIHEZihlNvLiLmrQIUJWM3cuTSjKzhDt6sY6z4=;
        b=BCiJBIEcGJGAvi0YKi8PpjmRhkCSPrb/06QruXF+kYPznDl7JS+ghcML27qYWpcBeK
         L+cTmt4Rp8EGmfxIo70C3+cGnPe9UziiUrKIIB9NEJxTzfibtYtwWU5sfLzI5xZTkmtG
         6YeYibV6SamU95tVuVilpUpVjQ3MzvlDbx9Wa5WtcYEOr5cvTRoYgVkyWhOmxxVSa7Wt
         Jn3syoPa1UdNvhSBmL2mhaqDpRAaxo2lxglSFrJqTML6YQjyghXBlgIx4dPpFrnE3rOP
         DVToGpXgyWCOTFGGudXE1sUacnEwdfWF9AK5/oz1kgDCJrxKXlH5Ai+dZdYLK2vCJ+dz
         fNCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797409975; x=1798014775; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        b=R9DgdiFOgMaa1V7xq5ArRFMWRE046AZlTzBWIarUTIR7tKJLb7hps9ITckkpD3g5oY
         aor9ayd94yo2/pHQ5d486drA6594UuW+EiABxVZABK8WWcSEK87mla5ulCJwtvcbM+2M
         mD8VVbivaw4sc7NxAv2u5oe+oJbGSJ+rezfeIqfmzHQ1Cv7kSC7pRV4VT2zCrdYARrYt
         4F70/XbCzhseGoPAMRbObw3Tf5PhEXsi89ym6iaDvRuNq8WutYVoiCAtY51NT64oc9Qn
         6N0RbYegaVEFpMoyUM/hppYv6zv2K3nZs5DKMgqo3EhP4/1itQ2DGSpeUG/Gvq1VxZ0p
         6SJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409975; x=1798014775;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y4YFscqmvdjOYspIbT45eatAVBXEbOavO37rHsKDKf0=;
        b=Qf409UDuxhZloiJuUL7PwxS1fIOaIla0I/hF+C68sYRIaLxZzXdJa4pGm4nKLLL8g2
         4ICNArw0yhSwAnld1CxlE5Yx8IQG5b1cDW9eRLDkSKB/p7QjT2cjKBWdu+LQ6ely70Pb
         1dJTZpv1gQbQlsPxnKpDDLPB6kw8GNE+oac8dCwljxMw/0HdczEmI9U5eXYBdftzxQQa
         Xov8le12xzxZbVge9Sxft8Ii94FhOZ8ffN8ZTj0iUDa1t7WUhNpgwTDwn/MsXdXBK1ts
         Lu/QuD5hTi3xJtEBzclFeZN4NmO+eJ9usg2cnI+OckK3HBWVMQErdoZK5g0uXYRvdZoJ
         jxdA==
X-Forwarded-Encrypted: i=1; AL+hErHi11H+8XKabkFGGc8dW0NEcsp+FoxAExDoTQSoZONV4NQwbfycNBuXbLuY38jfrQDp89pn3jn9bw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJsZas70+CbvSIukA2lovrt0dwoV57o4r+yiI/I56LR9qjUGAL
	SxzPO7Wym2Bf8ki1hKoUesLDCjp7l9zqY2S3u1RkWj7ibIaIgJL/29h6h+fZMf+spvmho2XNq+G
	XcHaWOXbm0iWRC08MuvkgIKgZT5ueyZDSLyRoNvHmiw==
X-Gm-Gg: AZFdTZdpIolQ66yYiQmB+649THPxrz6IhDbKiXnoUE8FgjvFB3Nl5e9UsGmwOZVqoRU
	G9H0I2/Uma4X6GnsAiq/wX0cMNCrpiFJJ9mTaIgXIwZnCBgTp1FuXxvQtjMYaDCustUoPw0edqK
	R1wWuOAs6seuRMX0MNAvZAjEiIZBRwonTmFGhL/JdTgOyUfdoqjZAdxbVrYem608o6JbqDb8PtS
	pFTPdtSomkOItZMCeMK5PT5mzHBmCop9Vrn8Aiyvz7yVdNEJGHceQsJKHc7hjd0+Wrsj4vZ5pAQ
	cX3f/lO85a6TF+C6yiZV4bKL/hRUMexXRmngpwlC2J18UUOnxkDzct1xOw52UV1tplK8+fB8LZQ
	oR2mvo5qHjiKaJr54cCfgwhhFL+zk2Z8uW9cNTxsXsxYmqLglNhN/bCWBaA==
X-Received: by 2002:a05:701a:cc19:10b0:1b5:e38d:302b with SMTP id
 a92af1059eb24-1b8edfeb2e8mr1414923c88.27.1797409974557; Wed, 16 Dec 2026
 00:32:54 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
 <clr2geghoxwnvf3gwzmrhipfoyeaeivkxlzjbmp54v3i3mugpu@cxxack5ijdin>
In-Reply-To: <clr2geghoxwnvf3gwzmrhipfoyeaeivkxlzjbmp54v3i3mugpu@cxxack5ijdin>
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Wed, 16 Dec 2026 14:02:43 +0530
X-Gm-Features: Aa3M54oQ2iR1a0ka0_3ZSmX3XWOGYJmlJHH0LWkL271-3njKnsS8nJzTLo3BLqc
Message-ID: <CAAPs2HT39TyaLJZ=iYCc8V8Zz0dabao0VejdhdyPBmj22hBJ9w@mail.gmail.com>
Subject: Re: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB wakeup
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
	Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@nxp.com>, jun.li@nxp.com
Content-Type: text/plain; charset="UTF-8"

Hi Xu,

> Could you explain why the resume time matters for you? Just want to understand
> more usecases.

The device Mecha Comet is a consumer device, so ideally we want near
instant wake from
deep sleep (think mobile phones), the USB reinit holds back the wakeup
sequence and causes
significant delay.

I timed some runs and you can observe the delay (in milli-seconds)
run  thaw_ms  xhci_ms  usb1_ms  usb2_ms  hub1-1_ms  hub2-1_ms  ss_fail
1       3226           0.7      136.6         204.9         450.0
   2864.2            1
2       3224           0.8      137.0         205.0         451.0
   2867.0            1
3       3225           0.8      137.1         204.6         452.2
   2865.0            1

```
[   80.208663] xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS
0x401, Reinit
[   80.208680] usb usb1: root hub lost power or was reset
[   80.208684] usb usb2: root hub lost power or was reset
[   80.483189] usb 1-1: reset high-speed USB device number 2 using xhci-hcd
[   83.015586] usb 2-1: reset SuperSpeed USB device number 2 using xhci-hcd
[   83.134731] usb 2-1: reset SuperSpeed USB device number 2 using xhci-hcd
[   83.406141] OOM killer enabled.
[   83.406148] Restarting tasks: Starting
[   83.407259] Restarting tasks: Done
[   83.407336] random: crng reseeded on system resumption
[   83.407520] usb 2-1: USB disconnect, device number 2
[   83.407774] nxpwifi_sdio mmc0:0001:1: bgscan already stopped!
[   83.435375] PM: suspend exit
```

> I'm afraid it's not acceptable, especially for power-sensitive user.

I understand your concern, that's why I propose setting it as an
optional `keep-power-in-suspend`
flag, similar to how mmc subsystem handles it. If the flag is set in
the dt, the user can bypass
suspend for dwc3 core and PHY, otherwise things work normally as they
are currently.

You can have a look at my commit based on 7.3 here:
https://github.com/mecha-org/linux/commit/a59c1f748b1c4d0fc23931129eaffdbc45671b49

> I just post a patchset for SS port resume time issue:
> https://lore.kernel.org/linux-usb/20261215111009.3748103-1-xu.yang_2@oss.nxp.com/T/#m4f60a6e2c8c002bd2ccb5440c5678b61f011e698
>
> Can you try if it works for you?

Yes, it fixes the SuperSpeed problem here. With your v2 series on top
of usb-testing, the SuperSpeed port is reset once right after the USB2
one and it never disconnects:

```
[  252.719582] usb usb1: root hub lost power or was reset
[  252.719595] usb usb2: root hub lost power or was reset
[  252.998286] usb 1-1: reset high-speed USB device number 3 using xhci-hcd
[  253.258639] usb 2-1: reset SuperSpeed USB device number 3 using xhci-hcd
```
So kernel resume goes from ~3.2 s to ~0.8 s on my board. I'll reply
with a Tested-by on the series thread.

Best regards,
Advait
