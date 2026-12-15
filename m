Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346539;
	b=MABozj93Yg/tDOyJ9tdokb5B9EKwUuVAmPPmA/nbaiIKZ/ae4R5IypTiLogamOdSYHNJ
	 QEYdL+G1DrPxtzPovCjeZtkUDJ7kYQt8y5SZEoZCqMy+szh/ZaU6nQPPnhBMti6ydqUwV
	 uI4HDlZKawYxyP8/HqGaqWxZVtONfM8JkCARneLmG76z20UnuifCF4DejIAVyfiKlWEm1
	 e/OLnyB2fEQ9L+x1Vrbw69daX+fFw0FCRNDoJTBcx7SAKddBVER4peT/JXnyy49xsGuHQ
	 uavIZq8c0/zWI4zp+Mwo30P9pVhLryXqp58dImgMdvVp5X9YreRBUqCRnOMOfYeKHjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
	b=NBCSlOb00ZjRf632vNrFnP39DOVsjlg6llTO7agHTB6F+DNWgKK4iRdYntCBNYeXAll1
	 Cx1+kC2ixx5p96s1KMhYx8QvKFuwWTXWOP522sn8quYtJmE4EizssR5dCdJXdSU24cRxP
	 uVyUbo6iPj24DZa5j5s6igGxus+3Iz/zRN124yyVQcqnY7hoGcMtjJUffASP8Yvlv0HiU
	 OwLNc0ViCCTpKJ+dYmYerB3mfxW/5vSnB14TvW6VZFcRY1/y48/kNVHyt25x7E7CIBs0e
	 e5KyacmxluKzgStHhwuLiZeWdc9r+RWqRLIUxK3obOS9dAmDTUuDRMEFru3XgGFnkEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=EO2qxLXN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F4F606A6A3
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F4F606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=EO2qxLXN
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso855829c88.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:55:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346538; cv=none;
        d=google.com; s=arc-20260327;
        b=ryofgfhc4dwyM7fIuwuEH96HjBuVvC2Raca0TZvAUVcT2Fl0SEjHiOBFpsdeiuq7TG
         37KK/jlxC5jUnvWNolnm4l7Xsd+H5uJi1tEbsIbaP2dTOJlzVOqswbxY7y/NXJT/R8/4
         8R8/6yQ2ymv/xEOw/S3Pgzj80XBoj6p4qmC3F1sXsiAJ7V+t4LSK2Ddf8+oq+v8ev7LN
         Ujd9wJsQ41jag7Ta3iL/+r1aqpCvVldJNlsYKShxVN3foi51CpRJDeo/f+XJb/fQDIMX
         /jwlHnbjKrhtgorKjEbrLH8oALkmFxWcRoiOpaMQWmjbIXZPixUXvlsyxu1cQyOmfIRY
         Lsnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        fh=GhgpPpRYlLibTH79uy3RI0eYqDm8gbcDJlAIlvKnHOU=;
        b=MJAwPGMQmKa+s4V/nQ6e6xctpDa9qBDtshV+3sha2lQlwEkEs/tzLpS2xV9TMKEcfo
         Q7qQVIwqyfqD0lEGYWcN97VHd6p+KObgGBoKgjQ6/G6ZIK5C9XBpfBeQVH4NEeyvytIl
         ETRBeqQfk7nnd8JPb4H1wjd3CkMIVhVIYx9Im7I8dWBZF+2r1fYAvad9Sj9PHjWVMMzm
         Fc0el7LbVKp2acDQSpoxi5bMz+nvcz6XJbKtmKCCqwzOTp0/SrdX9RO5ws1IDjCvzapd
         guFw0Z9SV4Fwexl4NQs+ncfFJ2IAQtfWknB7G5KlRb9eR8iHs7NmACLxJVAUoDrC3Voo
         tPJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797346538; x=1797951338; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        b=EO2qxLXNu0ZHedDnHGZGrp2sK5k8dN1zpZxBMvo8FDIqLTL52jJ/B9pdmFsrsuAD1o
         26WuaJIhRb85l3iYbeK/qIBce+8HEgrJXNch/Lk9+Icxxz778VWX5DrJmPukg3z3vGQZ
         VDSiG0m3kMtPP7NcfcuVv7iBayz7BmKKpT15UYkMZ5qZHhGpTm4WHX++yZ/ILE4JunJH
         +HXoWcyeo1Q9dKVyg9a6WwXOli9yyQ5icCzV8+g0ispY3u+TubQVFp+w3UzINXU3+z46
         k2Zxoq8vvGFP8tkN64QAODxchGpHtCIt51AJw9NkJgwz+f8oF6JpZc3zapgiSspkS4cD
         LDHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346538; x=1797951338;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        b=GDeHtE6L23/yKlYqJdFZ4Tvn59TIWqC+Sj73Xe7TJwk5flGPfl0zAO/xERoGyETXM/
         DmRjxjpLJoDflP581EXh9wwkV2HmxeUcLb/JkIe3Ees9ZXO0SBr5UA3IJdSleR1m84F+
         K7Jzi8YDBNSZUb8p+SOCat1shp3xXSFo/QoffalAAcZjOifLuD60/xQW1WBXQ0ZLkdeg
         Qd97lGzjezkGShdvs1OIc+B89Nu9r5v+C1cfCRc5F4sk2tDfKUdJAJAsxvJxfFI9YMG6
         XoS11ImOsj6R+ylx/QgKPugIsxKGsj0B5lFg3oK7i39Ts7uiklvH+2bE+MG6fcrijuWe
         QEeg==
X-Forwarded-Encrypted: i=1; AL+hErEpXd0K2UKtRGBnoOEPWX5yiDgBAEehFpw5cvzpbh5WCodmr2zQpaqoYjezQKaf1K7fu5aWVJePAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbT41i2rEcghMhd9SkLpGkPx847Jxs20f6bjzSs7z1aYmNYwr4
	w/cOPZu8wKmbCFprELVGg+HBm6XzG8QGZzgJ3xVsCAwkrJXKs2Oyq0QEFa7fKWCxfFL/PjfoTUv
	9f6b3IKGUQJvs1OgzDUw+w/xOi6N7oLYEg+Wu+exYDg==
X-Gm-Gg: AZFdTZcZDV+STesgc7yZcxCfmRmS5kjMPjzRnpfpxP/nuJ1eNbYNT66ksfhLe8RX2+5
	tsum5wSufDnkzfNw+tF9luNNK48/yifiJONL3T8t2HsRjBWi5RfIFpVbDkDcdoMeI4kGgPUdF/B
	A4fPWFNHXYn7SCmmTzb68ufXN1MY/zcGn06yndeQMkax6ZcuWdz4oB5LtvLCpg0R7t2lYW9Bq9n
	MFIVzD/Gn2TmgoysbkPju+zT120OFc2xUHhljp5Wt/F9roIdHl6hBpXya4WEh26jmB7a0CbHgqi
	7GpwLw8n4sRKcxu6FI4BaAjP4j+aoosb/oRXLhRIQVlHZ1tB4wP9hGENCrQMfW6zhCOyigsvSKI
	14FXnqN9hyCmJhw2DOJ161xXOk/NdANScLHC1h24UdiYtw75qoSPBppNtfbobaTr1yp0oSZMlU8
	lYx+I=
X-Received: by 2002:a05:701a:cbd2:10b0:1b7:7922:68b8 with SMTP id
 a92af1059eb24-1b783b10614mr1935027c88.5.1797346538277; Tue, 15 Dec 2026
 06:55:38 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Tue, 15 Dec 2026 20:25:27 +0530
X-Gm-Features: Aa3M54oL0as73XoxVugcYbrBzq7RUzSORc-K7BED7Jiqp9sJfaXCj4PpRyJGxKA
Message-ID: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
Subject: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB wakeup
To: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Ulf Hansson <ulfh@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Xu Yang <xu.yang_2@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

On i.MX8MP (Mecha Comet, dwc3-imx8mp in host mode with an onboard
GL3523 hub), USB is not configured as a wakeup source (explained later).
So, the glue's power/wakeup is disabled, and the dwc3 core child is never made
wakeup capable, dwc3_suspend_common() always takes the dwc3_core_exit()
path in system suspend, and genpd then powers off the HSIO USB domain.
Every resume ends with "xHC error in resume, USBSTS 0x411, Reinit", "root hub
lost power", and port resets on both halves of the hub, costing about
~2 s on device resume due to the reinit. I am trying to bring total resume time
down and this seems to be the largest cost.

Making USB a wakeup source doesn't seem to be an option: with wakeup
enabled on the glue, dwc3-imx8mp arms USB_WAKEUP_DPDM_EN and the
wakeup IRQ, and the system wakes up immediately after entering suspend.
I don't need USB wakeup, only for the controller to keep its state.

To avoid the reinit, I kept the controller and PHYs powered:
- set GENPD_FLAG_ACTIVE_WAKEUP on the HSIO USB domain in
  imx8mp-blk-ctrl (the USB PHY domains already have it);
- in dwc3-imx8mp, behind a `keep-power-in-suspend` DT property, enabled
  wakeup on the dwc3 core child only (so the core is kept instead of
  dwc3_core_exit(), with no wakeup armed on the glue), kept the
  suspend clock on, and set the awake path on the glue and PHY providers.

With this, xHCI resumes with its state intact, the USB2 side of the
hub no longer resets, and device resume drops to ~0.5 s. The
SuperSpeed side still resets, which I am investigating. Suspend
current goes from 0.029 A to 0.036 A.

How should I upstream this cleanly?
- Would dwc3 accept keeping the core powered when USB is not a wakeup
  source?
- Is a DT property acceptable for this, or should it be runtime policy?

Happy to send a series once I have some clarity.

Best regards,
Advait
