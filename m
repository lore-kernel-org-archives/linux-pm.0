Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.242.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915865;
	b=ehzRectf4D0XcZl0UfBJHNgBiyBypkQJDzRsauyVsXTq1LHvTCY04de99msGCHPsIs+o
	 yqzxoCeKWJiBVRPAx2xbdIgNdz6UPIwsibrHsHH9DOlt3tWfhjkhXz6YAvoesqAIt2jCT
	 FmEfHoU3rEpkYRWw0XMcdWQTqvqG1VMNan0x4074tfV6qSx/Y+b4maV5Pdfzt66knrrVF
	 JQ3mExKsJyh9T7L8bMhD4BKuudLKJGGAGFDXqQEma9N9uLku78ReHZaxiZu7EeC4Bq7bn
	 L179D0DDXr7LmrU1vYxsWCFTcQAnz/EtpaizmTE7ij5bICuWczF9owrJdv0Egt/luBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915865;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9S9FdDRruUVysVlMQxhH34usYATMRH5D0H1+8EKrLSk=;
	b=ZLsBl05EKEM8KAQbc6UV/4q2e7pWpV+qc93mog6i/GSM/M8OPni17K31Jb3yAMf9CVpq
	 rTDioLFSHVyuCzt3bg8ZP3D2oZWN3kJNQ1uyyX/iWW9FDb2mel9+7Zd11Vvf+OqPhUZ2c
	 CtNf1ENZiWM3hmiVIrynWjP92XGlUDvVhbSDW68j+YsHbpMzhoXT+mgqpViqIEdT+2LJ3
	 cOBu2fLruvDiYobE0KDmKF+FwI/RCbmRnMsIILpQxLmy3fgli5u/NwCWpZZyxjSWszO45
	 EZvXQAtoQM+do3NHENjAdgvdA9unhMag3tOb7/MVB6hi4TyXDMXpszZeRbrNzwOlFiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KkZ3EZw9;
	arc=none smtp.remote-ip=106.10.242.179
Received: from sonic303-2.consmr.mail.sg3.yahoo.com (sonic303-2.consmr.mail.sg3.yahoo.com [106.10.242.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508C9606A688
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 05:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508C9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KkZ3EZw9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797915862; bh=9S9FdDRruUVysVlMQxhH34usYATMRH5D0H1+8EKrLSk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=KkZ3EZw93pc7Qdysf+kbdAwHNQAmM7vpYqQm6oxkgQ+bYYzxZPAwM66+3qjEDOtv7UuuGvt5pNl
 HHOfMObWOSWRM2JSuDqCNEczVR5oB8LjFLMNX8CA7w5Yi2Njy/NBn4YAHDBoa2Pr56DAyABdn8VeP
 Om4fdSSkUl7Iun0a/fun2XcpWloGRpy14wIhqnt26iU1ScuRe3REQ28jd06g9EkZ+ByrlpkGCFsKN
 699wm+uY3pGSiqSXKR5ZX60NG4PX5Src6FFV0NcdI5vsI2YOFqkvXfZeBAGjgsPmcHCHRTiHIcQ1/
 UCWolBBId/N7VIdENefKv7EYC1JkGbqYoFbw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797915862; bh=8Jlf1Dik9HX6pTijf4ckeHo1LRQduLW+W4GB/B//o4V=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=txZFb9DAd3KWbejPEDKIFoLxga7
 rY0m3SImJWunEgIz57ZCx/BezlGjT5llMplbNdbhX4dKX1QRO7RLScPdJwUQUUmTOzSvAt1wl1Deq
 9PafqwpPgwCEDSPiCVCownDJgPyc5INaF3ds3SPZfx8+lpHVCLGTk+cDY1C76AxbnD3DMQ6tCiL7u
 3WpRGsN4YrpKPt7azJ12szBYPgbtmi886U8xnwPvXJA9ol7+q6nXIH34l4NZ+elOhdCMKtrh9Jned
 4GRZH7tiT0ZvZKH/mbY/dIeyjc5lNsWxCJ53gQ5SAFi1lEJgA/truW/pFvjUjlbgkkXJq2xpR0av4
 Tu7ZjHQ==
X-YMail-OSG: VlTQMaEVM1mtPwAFrWu3uk.2BtZSD1xH4U7bCpXHDtqWf75uTv9cPj1pUE8aWZS
 kWvs8hfDhbaUjyIuSlSw4uGUjs8EGHJs.X0SLqnL8I2C4iIZ7r47Ag4g_xtf170cD4BUR0VRISUk
 i4obFWO48sUZEu5y7L2n2NwsUAlhL8AFQUdceQsbvaSawcTKENFHEgWUndTQzxVzOZvDUEq_Ot5j
 POX4q.uyvdGej7uNpEleBr5EAYH.iTp2jgvXANSGxmHl5ZoUELfbdcVhCLqNuqX4ijDKj6S8H6XU
 mRMl_p8rzZRulyHkQcI18CK6qu8JPDVoX4xRMPZpUwDG4PgLof0_2WXIBi_82xPBjHWH9TNS7.Y4
 o6cbQ_p0L5jXKMHZGJoxgjqi9KKVx_jSCTkGVULgbK0GDhtH5Bbgf9GPloiEwV8q27m7WHvvBDiB
 BD1UQK_V1r4bfLfgd7Yhq3Exu.C1XgIvao7az4tp.bnpHqQ6Oc9kggsT4zDxTfi8YXFNAvgTs52L
 CzuXxYBzpnR.iPf.3lesUPTtnpJ3q.vPeP5nbzDAG1iDawmCBfj6aAViCz10fUuhT8PSYJBqEIik
 MYyG8Z0xI3nKx9UBHj5jPrqsOA5fFEXSr42TcpfmguWJfGLjC1issMB9xzqSbS.nyRXCB5t5CN5k
 5XjkmVp92INLUHvZzCEpZJePrlwyqpE18pyTPUtsRqj3CEHfnzst7ycHU4SJeGG4ODzx0.ZylihR
 4EcUo43cPVNCcUMkcDPn5jy2qKK_._JwjGc4wl5kTtBbCRh3VHtHmbRXd8WNhfD2CPFse6SL6LLK
 qAmRLGPUuK8904TTcA1QuxVnpu2mcmzcos2mwU4Zi5hKqtKuy2biXwbdPSmrrzzZOxRRzbs1MWoY
 olgBwNngXExtXCvXfYqpj7KhkEjMZYNiceYhITLXMwFgXnvgxc2m._FugsRlNBTe94JX3odN0MR5
 _WYWsdWbZyoy.BT8qMFXjt0f0GYSr8aQxh_C9jfxEP8rCPGeSvxCvxyWmVWMybEye3aTjhG0v7hH
 idO.a_sBceKGP.CI5F3THdbyMPT4SzgQ9tuyjGJiUb3TecLyXqKWelIDWoa5mIdzKbqMxPQoeRnK
 bZbCQFvzD_ShcZXBZUmt0hC4XtbJS3lPcQ21Bk3rubGGgUZbhr6pgQxLcFDPHBf3PoNaJ66gWE25
 EqTczhnHlWcprWFQ7hejvQLjla43mA6RbxEhpnjlsbEPAa4lQ88itIxV1EfJJD4Swalj6uAta7Sd
 YdYsVPqpPscEKiQnSUHD85j412TPjC4zj.zsGbZLNcfDTo_k62XEOMMOXKyQrPxC0Mwhg8NxHKl0
 I_jo1XwAoATQX1nt8BqOpZOsS4KS9OTyjiwR_eOUhwYPO67iRJI50CkJOXKjoi3wU_t4LHCFG6we
 J8NR5mZjY.OR0DgOUVfI2as4eJTxg_7zvxM65a8LM8rT6UfNnHbr0glYc1dOTDpUVyMy1x4hdC_R
 JiYOfJLEE.WPSzxOKYzpHgWOeekAeXOagixbsx8Gewyd4ZchiQMv4loX.8h5BhD77wjpYYFXH6Ik
 PmrZxT3DmX3u.5smwLnOlESe3qMip43HzslL1fcSjqHtG7PWT_GfqR1v5bEouULP0eyTfdf3H7J6
 dnlkFkFwuwEl6SV5iIywRfUkzyV5jL6dpNEk95beEL3_9KCW0IL.8vUCq4kKWW3ccnHEzoyauuGT
 2PTOdJbr21Z.JyzIkHwp4ZUCNw_yFqQO.fV3Jkp8HNrqzJMBlKH.U9piPDtdRigS6j3mFJ.hkvlI
 mmI..rrxWETctnc4Vn4bmeW.znDUKpGy_GCG8YN1RHEMt829K.1ePD2mfB8pK9be9wVHbUSfdXWZ
 T7ht94XfO3GCOpklvU2A5nM1beao19zEYlEGRg_HvNd1UGSlog5TrLngAW7AzFWaMsMxGaPlq7fk
 U1ydQ5osiFsJ.RAvCedZrF0q4xzAiCgjp29RfRAuv.ptNQm7umQ5NO38kli_BW45IeJw0d7Zf4jw
 jkMfrJIlMetyspTcXKVbyl2Z20pUusE2tXpx0YHdxMDrZpF9XLlOK9VIAtKpEJmTrTPpFn99mxSg
 GuLw89_ypcywmpKPyBqxrn7xmtn43R82HZcGXx21qIbBC3hAmoHzflwx4c35CwripwFobaWBohg_
 DlM0XcQ2_LYcjVWczzdQ_doGCTBVg0NxSs6WKBXRSQ.V9bF9BvW4nJLBs0PBwvge7EbYBoluKFKb
 iQFtZv3g9V7NSaUF8J5JHdLpUwimmAdwFVRZRasPl26dA.znbFpMt9p4j6GnclyEnjUwJr9eLClz
 KCy2z9pP0g2rc1zj8Ky1V3Q--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 1026c5c5-44ea-4b25-b0d4-880a2e601b62
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Tue, 22 Dec 2026 05:04:22 +0000
Received: by hermes--production-sg3-5ff9d6888d-l47bf (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 78e948768b4ee8ba6acdb04dabe20266;
          Tue, 22 Dec 2026 05:02:21 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Chia-I Wu <olvaffe@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
Date: Tue, 22 Dec 2026 10:32:14 +0530
Message-ID: <20261222050216.24322-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com> <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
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

Hi Nicolas,

On Mon, 14 Dec 2026 13:25:54 +0100, Nicolas Frattaroli wrote:
> Plus, I don't see how you can get -ERANGE from a read from the
> nvmem cell.

It's new in v7.4, from the commit Chia-I found: ae35ac13e1a5 ("nvmem:
core: reject reads and writes beyond the device size"). The driver
registers a 4 byte device with the cell at offset 0xd8, so every read of
it is now rejected. It isn't related to the DT. Sorry, I should have
named that commit in the patch.

It's also queued for 7.3-stable, which has the same code here.

For v2 I'd keep the size at 4, put the cell at offset 0 and read
GF_REG_SHADER_PRESENT in the callback, so that the rest of the shared
memory isn't exposed. Is that OK for you, or do you prefer this version?

Best regards,
Venkat
