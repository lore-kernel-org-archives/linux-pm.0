Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.241.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598858;
	b=4lEj7R2ZL9nzuO3pyuaw7rvYtAtHGTjdDj9pZE0k9JC5M9F2+FMrVgGmP4XH8v1CRSs5
	 oBq4tcg88IvmBeAqCfaUnYJk+y2Iv1//NPQqutz5yz3T3BCMxDiIsRoIyeGVcNkZ+eq+2
	 0Xg9neDC/J7LTGEMCfoF4AjUC8hQHDfHB9wsBKh3erLub1DDzvlyHPoiWnwzuLNAjkKg2
	 0eQ18kQSa5RrW3HdBVlvQTqevz40LpnVI4QcfksmWBaJLlPjfMriYesRO15AYEi6Ds+PT
	 Fb5So849Cm5lOzc5kJ4quW7ybTObEpjHj801jlgcMz0KBrw3RvkLPEsnWJiC1emnMnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598858;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yWKNi2jizW8pEe/fUDwvG78sml5TdGbKpZzpR754H5g=;
	b=fiAUQXN5acRundu7xdv/HU3NUYyHtTLyY6phOwdGZrgMwSzLUW+FyoN2xi28rDvHAk7p
	 ZC2vnQU9GbFpUA2Mpp07yy4tPyxXw5qYZrKUwwYUdNWL0W3KGyzExSGHDNRHNuSTVQqX5
	 PF1GEsk9fytpeZ57rT0xToUu97DcLlPSZWW7zM5UvLIMvnyWP0hxqDAvkI8Iv2risSDMY
	 mrSbQjnDxUNNoeSQzo45MCJjcAOF/9GKDjAqTfYF6XmnXYT4pKg/df1cPd3oIKv3YRAJ8
	 0mqCILktf674HqC7HwmTJSDJlLbmI2AfNq1KGbsdCm9U5ioSZM6cBpLBfJpr9NNCXOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=a9w42sBf;
	arc=none smtp.remote-ip=106.10.241.83
Received: from sonic305-20.consmr.mail.sg3.yahoo.com (sonic305-20.consmr.mail.sg3.yahoo.com [106.10.241.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B315A606A6B2
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B315A606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=a9w42sBf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598855; bh=yWKNi2jizW8pEe/fUDwvG78sml5TdGbKpZzpR754H5g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=a9w42sBffbgqrAZM3fZ4rp0Lp/rI78D4vm4okmUQpSTF57T9HvKgb25IKNEKMRy+/1+cCr9TBub
 dbjoSaQPioayeJB9hUw2k42OIcSUIkmkyGJZA6P5rKrLVaWAFCuUbb5nH1QPSTjroYuILASsnlVoO
 Z7xSvOIZFEln4sB3O9HZVXOyQ+vLlh+7Zg523O+LfY6Q8oAPKIiUw+3kOMt8ho6ZGwU3q+ynRhrnL
 GJ/63ziAIknrKnyJmSqwTQw4qdD1BD1+KdFGyKAZ58+Mjgd9zE1xsrIAyR2/rHouhEHBMnl/ka9K+
 j5+URYSAwHmGdF0wvwth5bpp24HCguN4rrlQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598855; bh=ZIUGlkukEr+daHHY6rJ8DQesaghvJGsEJGphV+rbs4v=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=UfU7mdMFnIJbIIj/z5kFWPYH3Gh
 1r0Bd5dyi4USZxRwaf0NCe7ILsNwBhgVO/n6KiTTnaKvO1a5fShJfTmM1d7+y6nm5fs2Ary+DUtHW
 y0CI7Kjp1RW2a8n5evv33cBPPcgFHvVeZ76dBtVKrZQgt57w15Xm7UHzylT1f6ZKJavfN1b1masEu
 32ESjH/lcv7Pg0dqRiofezdFyyAD1Ru+nCK1Ooq4xU2RzrM5ljSdnWMsBA9sj0Nq1ezHMzjAtmdC/
 2zrqwpxTGBiMcXk9In9XVVckvP5BEqvVv0KkXEQLE689lpP53ua6jYv/G0FLyEe+xdHnaI2YwWBwe
 xR7C4OQ==
X-YMail-OSG: V1q_4TIVM1nFC3jnhbs.7er5_3jhozVAwqUObbteYCfrCkOD8rn16AUwMj1ZdnT
 HoSdyL_5y4X7cWc97kPdcBmQ25nvvvcVP4hRf5HG6geuBDvcCwpW_Myu7t3PglII9j.38SBVwPWg
 vZqGpxv1703Up9wXOPEYS7vEZ7wgTiDT35B7rr_.Fwhg.t75AXoFy2UrbKoS8sUvHaCy9H5uLYMr
 rrPnS1Gm6hFO3S_NZtZjZ.exdoFI76768icynGkRRjdEKxtOAnFQqc9x0DRn6r9FdjlPYJgJWqKq
 kUE9FPgb7jL7lI_gaJBei7WAvGRNryu0KgrutcK8Rj4t.i_OA_3gGHy1VXM7.LePMfvXsCNTUZk6
 y61zUcDmkYvBV1vTej.l9xjhtTPKoXWH4PNf98HSztJO.YFMQh.lDhPhpmgRA.t1xDbO568IeoxF
 YhAVmW5RdO1rUvSyD1f0Qvu0PLDR9sAm5sMtRjNscmBXoH95x76d6fEQA9DqDKZL.206fXQBxHH7
 kRoduiYSwzwysDez2Ol04c9RwjRqhxMQKFOOtkWGW7F3GYBuIOZL81HsigtiOIO_KEKTfiPkN.oP
 tSjOtxoJCDxCY6zH9HJoI.M8h_du3AOE1fOKSVIPGKyvE.6.InOEvvNAUZ8M_V0r67Vmkf1Ye2m6
 8YvhwFAfwIQKJJ.f6i3_4yPEwZuQLnnCWjnZaOolaH76BmFtpKoUKWpMgt1ya4XxXzCBuLq_BEK8
 l4E7eKLHcHG2AjyH.LKSDEcgPsn5rEewCesXjzP.7RxnQQYMWnlTsteLsJbO73SaBdaxirKjeW10
 1diom_oXFWx88sOj8b5v6jLXgXK4qPpOBqGf30olYtUp.LhFS2S5PPzSTLD6ZZVkJwXVZ4JhrbSW
 9miVtsFtMrM.i0ySG9tyS9Dqcin7ZVDlRuTxE8mQbtWfg7EBfXHRMa2jF4_G1HSTfdqogC7Topd5
 vhUbbi1pwzUzQUAnkz.41TdNsuhMMckGMykZMv.RxMETN2okDHB9kTIwpZpuzbwIdmj0UUmrqz9l
 ph9802emaccGsaCLbovcmQsMOyNKwZe6ejo0p1AxQHOWT8j2bCMesuuZtr3tFTZVEF7YqiiT6OXT
 xERX9J2e3hsmdGuhDgDAr1ITQ9kOOJAK6G_Iycq0CwLWyNgBCjmUXhdk5rhHst.CCenPUyeEOg0M
 3935Rn7jRA_n8cJgsbwspIXZb0dupLmGkN7JiV_RTtXSWsmUCEc3lC_FRpJRoph2l8kUEGm8eMr7
 ODIB3MWwtLvYrUPOucz19hOgm7fqBaWxFeuBbx6pBA1zS.1A.RPnk1jqZYiIXsZ58yjuam4hDSYX
 GVE3sOFofa3IIS8d9SCP6s7kdcW2r1fbOPRAL5HlRgCx_0nzcayU_V8y7T5fQdRYA_9HunJ1nHR5
 YLU2Ux7GPRXSXeXaTimNJTw6G31eu9tol2SPuNGvu7FLNkX8KfJgjT9YHjQ4aUYexk.bI.tUfjPc
 cO1x15u2KFERaEePt0ZRbjQz7ZiQ8DPtJ0ZDVBI_VcZ6lZlJ1WO8OMhMT74uSFCDWH.WA1PnMR.P
 PfuEnsaQUv8gywK38XtDsH37XXodRuwd2g1MpQmD6GJLur5myD8Mr0jvoWxA3z.NXPhqQj7KOrfD
 nyk2MaScGELnKPpMCAv4D_a.blODwpryPF3occvogBizWmb0spHMD.0JAnlStJ.Sq02odMnDpKTH
 uXDUwafV9mEqH6Kpl27lNJl5Cw.bfb32lfBM68jBd9WHmrRk1a5rBnWpcimDCxL.NLZwu1nH6Y6G
 3uM362w445U0HlNsc2S_aU9k_bjE1jxfFNqJBisiLbHln27bv4R2ZFQ5jtlP5952ja9bohdm0aRr
 4v.xPtfcpzFIstYNo28h8cxsJf4jWkaW2TwPOl33DgkOsraq0F40HOrrDfaV6M8Tj.3iVlWaamiU
 j8Qz8Ta3p62CpGHNF9v3Qf34lLaXtVCPr4rhnmAGOjHeQX7KbeShf9jBHsvFYaP2sJ8E5nVaYWNQ
 tt9x68iMnxc3MsslDDIHjsi.3bLFp80du9wd4I2WqjMYpu4iLX5pybrAHreBSJJibGvUdn1G8qEe
 KUj.AWuLfdERKOVaUOoNgJfKUY5DzpnGclAA_9YL_n8Mw8bsozAJ61kWWM4FOwyNsdnREmOOlX8c
 qss_eudXiuwssCnZlXcetG1RpqmjNpswYkiTSEi39KGcq7EpMfHrGteF6INKAIYwt39Ic6ePYxt_
 mxPBNdRA6YdZT.nL0w31u.C32oj3pEQ--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: cf06be6d-af27-42c9-b46b-443f88d14813
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.sg3.yahoo.com with HTTP; Fri, 18 Dec 2026 13:00:55 +0000
Received: by hermes--production-bf1-8768df57c-4wzwx (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 92902d05fc8287b1c0cfceaebc67332e;
          Fri, 18 Dec 2026 13:00:52 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Lee Jones <lee@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-usb@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-iio@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 04/12] dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
Date: Fri, 18 Dec 2026 18:30:38 +0530
Message-ID: <20261218-aries-mt6375-v2-04-reply-1@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-taupe-chimera-of-recreation-d858ae@quoll>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com> <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com> <20261218-taupe-chimera-of-recreation-d858ae@quoll>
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

Hi Krzysztof,

On Fri, Dec 18, 2026 at 09:24:53AM +0100, Krzysztof Kozlowski wrote:
>> +  interrupt-controller: true
>> +
>> +  "#interrupt-cells":
>> +    const: 1
>
> Why do you need to represent internal device routing - like ADC channels
> and interrupts in DT? We don't do this for I2C devices.

No good reason. Nothing outside the MT6375 uses its interrupts; only its
own charger and TCPC functions do. I modelled this on the MT6370 binding,
which does the same, but I see that isn't the way to go for a new one.

In v3 I'll drop interrupt-controller and #interrupt-cells. The MFD driver
will hand each function its interrupts as named resources from its
regmap-irq domain, so the charger and tcpc nodes lose their interrupts
properties as well.

>> +      "#io-channel-cells":
>> +        const: 1
>
> No resources here, so this should be folded into the parent node.

OK. #io-channel-cells moves to the PMIC node and the adc node goes away.
The PMIC stays an IIO provider because the board's external charger reads
the charger input voltage from it.

>> +  gauge:
>
> fuel-gauge

Will rename it.

The charger, fuel-gauge and tcpc nodes stay. They carry their own
properties (monitored-battery and the OTG VBUS regulator, the shunt and
thermistor data, the USB-C connector). Please tell me if you'd rather see
those folded into the parent as well.

Thanks,
Venkat
