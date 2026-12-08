Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.242.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746309;
	b=dk5dgFeG/Ly8UKrZcIy1uqo/nCq81rLFDWizT+2cXGLH6twdKMWVta24/nlslWQTBWON
	 dy9kA3bjsvElFXhHkiEoC9moRtXjO/uG2LX5/MI/d/cfw5xrvSkEVAXOUkxEpYDXraSyS
	 iXda0YhWbMkzkvaP9oRsXSiVaNvrm/mlcUxhXvgGl3SGNtG3HCjYJSJQLhE12Ne16iFgm
	 3ZXFP56w9QQ+OC5YVk4TixzvlFpeUJKPcVOTXyKrPo1yl0ROC+v5o0tHzDS5vUSAUMJ+R
	 GIw3ugM8uQ1AeyxK2Q2krAzK0KiTM+40ZfZLb627dUHB9g6yCfsa+lHs05HbLqVmo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746309;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kKcgvTb/KQhqc3V4TbAi9OOY4O6Alr0Xip+fDZBY1Yk=;
	b=VFk8R8sz0ng37pp+rWCxqh1ukbxQUZ9i+BAVKlkWxr3IFkKxX6FI5H1zI6fUsrJPTCYy
	 fnAC8Y3uXrFnPp77mXygWWNal9T4EROvRUGQUq/x99RmwXAXOqhH35JIJrZNuq8slzqMe
	 //JRxVRv7ZEdtTquCq7CRZCNm4gd0q4SQhHSPpuDHhl3U3s+cA40BZPWqko0I1ZvRUMM1
	 Y8rVpI9l3QNuPPBe8vwY6bBoea2vckEau4had3+z89u6QoL2YT7uaurKQ+QBChAjY8npB
	 XbomRKxguz+RcmlBR+B/3AryPzs/beWFPzEIp4dp6jWh+w9NW5FkxJTN9snIGIzuusQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=eOJcu898;
	arc=none smtp.remote-ip=106.10.242.210
Received: from sonic304-20.consmr.mail.sg3.yahoo.com (sonic304-20.consmr.mail.sg3.yahoo.com [106.10.242.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC874606A334
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 16:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC874606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=eOJcu898
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796746307; bh=kKcgvTb/KQhqc3V4TbAi9OOY4O6Alr0Xip+fDZBY1Yk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=eOJcu898CoV+b7A2XIkyxpGbPcM+yi/dOXXwrZqITy7jdFt+reLPEZ4FZzRcyXHmNVsNxocqHTV
 kojCDH+ftcSJhCTWnMH7Ft2fOq4CzubGOL/mvV7pRrzKfm/xgTrIDg15TzOcuFCaOskmZ1wF8oD7Q
 y78CLcSl47vxNsKVczflqbJxiCGiALatT5VD8/43s4hTscwHmXJDA8rxAqhOd7XmgQIt567UkS1bw
 s5wj2nzKOTdW2rhCGpedhNnYxqp7Pyjgvi92oKm4TlKSEC2Dk+Xe5//erOCJmcgeZffGS8LGnVOHe
 5XSCFgkowyxMMNCGOKJKUWwJb/KnFFIaWvbw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796746307; bh=KF66zumzZCueg0o1Acejg1ywyqx1S4T/Ay9T/mHJfkp=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=CHVUdZ+ffn9bkxe2UT/cCudh2xF
 NRjBeFh0SaDjh2YqOP+vuQVXeZ5dCxxzFqSJ+R3hM+2cqOoq3RWru8trO/IphZ3jJbZXnMqs7gMOh
 yLOp/jxB/68zQ8Ncf240g8O7JfT70Sw/M0Ygzc7dmj0IqgrXFkLmoRszXI/u/G5YVmKAeS/DnwTbv
 qNIyh3dFKulg7jhfFMQvfy0DUd5AihDeVfIikHFDiEVfT0rezxPQuKybglPPWnfoHluBwB03sJq54
 xyhLn0CRFfP1g6kUFR5AALqQCwFTSZfbSHOD8yMZUraEWSGBoejIaCBqKMdh7lWE9z3sTQ0ni7sAN
 IJ/kmmA==
X-YMail-OSG: 0vshkucVM1nys0MaEKHjEct2tNTp2AxPKSMapEtZLYyvsTWkE7m4VIAcjj89ZN_
 cIuQx.1SDE9b75KvvGnwPbuJh2kwcItPJeEykC6pCsVmhpX7LF_rU_hu4OqaUdTHanMe3POukR7q
 vTGxzWY7IcTndoX6JhUHz70aeG9Nu7Q84HnvNUYUGjIOYpBd2boAGIFFad2D0hxvEXprzoopfmCe
 zIbsm8nrBNTx5c2iiIuFrQvFd5qG0MoWMJKzJh7LxchN137eVGxce5lC0YGGXioe7LI_YfXLsnOe
 fARm52Uv_PiPaCeOQlVq.nMHK8vRHWY5prw0cyRXAlWp3j72ACrT3O0D9V6fHx0I79dgW6j3QXRw
 AVqRngvKjldljeu7B96GJrVHAge6G1UOAK8_N.qt2VbhOHOmVvOf1NaraVljKZxpkre8Hm8BoxBM
 LN3TpqRXEiaRvuZLm8.M17nh_KLkH.3kZl0oFLythKX8DnSbOpPX3Sqq1528NwBdrgc9qW_utyGW
 lRabeL8bzHqRAboJBsre6ci0HaRxt8KZaeXUr9U_Vbiz9hZjLPKKs5KcWZZa.FVm_w1gMcWzxina
 aHalPQtvn1JXnUgvMJYG1eHlykO3DadUMwUNQaTO8WRsdo4jEmP2SW0y4MauN5dbNHythNHz.S6W
 vjwL4YwSR8tc10x8pOAjaj61iiBjByLp.9eARmmR44UHBgmzeoKQnIyY4rwNcKHX95YtGxv3XSTm
 lLsxoh3eykpg4c3UXTACPCXglheQe7Zk4Cd_GaMP4y9.jMWo8JE0GvBVnDBc.XwgxhK6t0qhLtGa
 Ob0ze3IpXiZTZRx8i44GGGw27nkipNgccWYa7KzPH65ZOISSxfIK7oKrBaaKz960rcVj9vNe6BjP
 hZbFVfomy2BgCpTsaAmZ_cgz2mFZdwX6_Ga5jYyiHxjortUZ.20TqccJkZN69bjVUyu4dP6NKFJ3
 8KGX8bg3UzyHd5eOyyZ9V8IK_cM_nVs_Hanx4305VSsBEsvWDhIM7aPjDvH4m8FZTz0tz9rzO5yZ
 e_Yi88_bcA9BlQYTeN22WogPXHMm7V1YVNovwlQJ1T42tZoulmfQxy3rCLC.h5jkuL.ekJwnDuz0
 B20zEGrjIf0iVKXKh4xaOaPKdYA.bYCLSMSNpgqckhi8yc0nt6cfE.on45FC2roP..5JQlfFr2zY
 wHgd2eTG_DgjZClLBMVrGQI69KiBuoiIyO.82QRamvHgDcDbbtY8NngM_zUU8GmKmvPqGZnoLt_E
 JhrU8G3VDjFTdipLHA7tG7fJNmT2WRJlfybQ.6RNj1nBTBPjN0IVmK4SA.LKKaZyRM6aR4tKtl7R
 r2rzD0DxZTe7mq88dGorMWnEWNeHlsBBqTA8RwmsL38Cmo9.KufpEghONxSeTQkTslAKzruNr46y
 xQK1Ek9h9DeizEyr0912aynNgbqbp3rVioRr7rusPfvSiPGbrNda.WrPa.1_UVTqel.zESKvBsrg
 Gf1B1YA69wrrumdbfrRwkemwM6vtg1zZpryXlhkZhcKFVTd7BmBpacP9JnkCt5ONKT4h0Jgw.VSh
 UD1DS083RYS1CrncE6WnpQDuF5f_BKYvcZ.g..ywlqOkBQK4m9MQUyaxDou7_qGRVksXPzCnaT8U
 vOYFBygk7YtTwVDI3.0wdMrS8NKAfC5zHutGXCTThtAK7vodnIvEzz8gZSnRM8OnxXqZxEvtTLmf
 HCCBxKBekh820jmToNG1N45mjaBj9jJ0LoO29n1QaMExcP056D9p5oyE3.H32R2CGwfOgOaToRfc
 pKNl_NATEXjU8145SkBOp1KEhD0_iGeqQExeqofiM9lsp54gbAXapte6lW2U9z_ff6pb3MO_Tpg3
 j0IblMRZBxhLkUWAuEc7yMQEbstdnWQl9AqEW_YGjqFA5dNX43cI17suZvdWDDDAjh4_Vg5Xkue.
 v1Xuy_xlCQskTAOb8csOLQRuCovrABQNNeksYUQ1c5hkWrkCM.VHvZk7TvPQP8XjTfhBXTZKMX09
 aR08Mjlrkolr_lOR9Dojey.UGGf3Ri5xiIMi5FLqeTK6hj0_rdRKX3lyeO8ey5_b3NJ7osKL3n73
 lnqrVF.2TZh.aJOzuZ7IGn_SWcfLXicizGagr3vluNrQaDsi9Nxc.xr4udq3FHz3W0DnbC_PrAGX
 s6jhYVr7FhGn0XCXPls8hobhwY.poamR4O9K4wXXcD.mD.9Af8ROO8QSfZkaOojc7.x85HZm4lw6
 6QPgffOJjX0WiieYDSNPcxDG4tKk3Ckkgy4MVNDqOR.aj
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: d0d5ccbd-3c01-4674-9b94-5c608c829aa9
Received: from sonic.gate.mail.ne1.yahoo.com by sonic304.consmr.mail.sg3.yahoo.com with HTTP; Tue, 8 Dec 2026 16:11:47 +0000
Received: by hermes--production-sg3-5ff9d6888d-8v9g8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 43e7064fcf62a2645ed02b15eaf1dd9b;
          Tue, 08 Dec 2026 16:11:44 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Joonhoe Kim <26rote@gmail.com>,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] power: supply: qcom_battmgr: Apply a USB input current limit set early
Date: Tue,  8 Dec 2026 21:41:28 +0530
Message-ID: <20261208161141.1393169-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axJAJouH51Rymx_f@venus>
References: <20261123-vantage-battmgr-v2-0-03a419078d0a@yahoo.com> <20261123-vantage-battmgr-v2-1-03a419078d0a@yahoo.com> <axJAJouH51Rymx_f@venus>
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

Hi Sebastian,

On Fri, Dec 04, 2026 at 05:39:35AM +0100, Sebastian Reichel wrote:
>> +	/* USB input current limit set before the service was up, in uA */
>> +	bool usb_icl_pending;
>
> usb_icl_pending can be implied by usb_icl != 0.

Agreed, I will drop it.

>> +	mutex_lock(&battmgr->lock);
>> +	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
>> +					    USB_INPUT_CURR_LIMIT, icl);
>> +	mutex_unlock(&battmgr->lock);
>
> This function should just use:
>
> guard(mutex)(battmgr->lock);

Will do. Konrad asked for the same on v1.

> battmgr->usb_icl = pval->intval;
>
> /* cached value is written when service is brought up */
> if (!battmgr->service_up)
>     return 0;
>
> return qcom_battmgr_usb_set_icl(battmgr, battmgr->usb_icl);

[...]

> if (battmgr->usb_icl) {
>     ret = qcom_battmgr_usb_set_icl(battmgr, battmgr->usb_icl);
>     if (ret)
>         ...
> }

Thanks, that is simpler. Since the value is no longer cleared once it
has been sent, the enable work also sends it again after the firmware
restarts, which covers the replay I asked Konrad about on v1 [2] without
any extra code. I will store and read usb_icl under battmgr->lock so a
limit set while the service is coming up is not lost.

On v1 Konrad suggested a different approach: register the power
supplies only once the service first comes up, instead of keeping the
value [1]. As far as I can tell, your version keeps the probe flow as
it is and gives the replay after a firmware restart for free, so I
would go with yours in v3 unless Konrad objects. Konrad, would that
work for you?

v3 will also make sure the charger type is known before 2/2 checks it
when the stored limit is sent at service up, as noted in my reply to
Konrad [2].

v3 will take a while, as the phone is in repair and I don't want to
send it untested.

[1] https://lore.kernel.org/all/f86abf69-8e3c-47d1-ab73-b6847963142a@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261201160910.169252-1-venkat.yadlapati@yahoo.com/

Thanks,
Venkat
