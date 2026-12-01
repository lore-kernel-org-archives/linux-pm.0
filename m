Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.242.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141358;
	b=hI90Cwi6tYfHsPsvZ1JF3EsphL5NeTLxswJo/7TJ9ZLohwMxdPvcxjMsAnMgeqSyQjRV
	 LPQFqqoCxobvdy2JPNfnrt50U8aXH4+1UhRTIXt1s+JlbZpNRaFIxfGKbmBcB+bRgGTU4
	 qa45KUCSh9qaBFXeqXqtk93TyBc4+lb2JPOFWd8Wv3smTBh2G3i50HUhAp97WewE0sLVN
	 1v1An6V58JiW1NjB9gHU+bgZQSY5GN30yw2RyMGW8L0mmNtTdJJri5LsbrdawWy51La+9
	 lV/yfcUzatXdfy2Htw9CqD97tlxjMpmlqSX5dFXdgI7HrBY0qqBYb/rMiRnGGjj4fZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141358;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uddvD47+KJS7DcPYhNLR5uI9CEzFuJ+s1iWBlnGnIaA=;
	b=y5Kq3GhyPM1/f8R0dBUe6qpL1ieYDQGJ9fWn1v0r3tMpMA7TTFGxt3ldEUIQhT4xI//f
	 XJ7SeaEBIZSd+rhxyclz34RG65MQFjpbSAhRZqo7Avqh3LBvdBd+QgoSxC8TPQqhGqLb/
	 /3xDuCCqUkO1HkZ7C0Pzba4TVwELFjlPNs21YZcWnZFwgHD3mTVokkIs+vxMsGu2HqBwm
	 LMGdPcH+99OU55w/isSMj6/3lmkOooDPok15fssgshnTKpm9sN6ZFBf4qMoZaQVCFILIp
	 s5F7qdJ50A53usI5/ktjeJMBGNeutveJqoVIOAcwGctaxE5tEae6UCoWPGU4QYXqRnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=r6s62Ge0;
	arc=none smtp.remote-ip=106.10.242.38
Received: from sonic303-21.consmr.mail.sg3.yahoo.com (sonic303-21.consmr.mail.sg3.yahoo.com [106.10.242.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C96606A32C
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 16:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C96606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=r6s62Ge0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796141355; bh=uddvD47+KJS7DcPYhNLR5uI9CEzFuJ+s1iWBlnGnIaA=; h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type; b=r6s62Ge0p7PUAtDaFj93j7xqTd/2JkY1VTeZbhjOI+A6x8eFiSNpEz4fl4vXpC1ZY7iBl5LmDRtlNwf2ppTvIgWXM4PGDC7LbUJeCLG0E9UjC1sDD6ppK18sBGvlqqrtLF2BWk1rL8zpQPR2mB2Lrf0o2A39xxAmbS/Ziv8oiQ3soz7tBcc3bVVjZUN4EN15WNqXbpaymb133+kKGfXXANHYi4Pi+ZPEidq8E/XNBAzrDEbMY9S1r8nFmGT7iLZDVIkg8yn9N10wxAqhqGKKofntr4uyNOhg6tglMwaZ/SOzuauB9gwSTxXZdGiDdgvRFWRq0eyFAX5UUBAkXs+brA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796141355; bh=Ks5c/oo2m3pItvMvtsl5KzPgKlV3GhqdmoquBR82LIP=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=hEpWLzulHMjZABAz1oIQCCU72ok8i4NFYDoz0tqVqJpulBc2MJaoqvvVYyVDRaaUeKmiWafn0l9c7Ze7Z4LPrjSzr8AvkUifX5FPkrj+xtSh4OAPsQ0MxNads30pdwHHyEcJirB6AGaRr6GEoHALwTfnPMG05oXuI5nFQdQIZfTxu5Z05PrwTLV21IZmfIt0ZVvZBdqg1dFzgqSnIcJPfzsmZvdXYFcyWvANcxcIySxk02u3CRfDe0xHjXJGZVaXEcbJNKGi0W2MYSYx2PwU+UZgo1GcpCADzlVKbN+BvOdhCOMJK7uPtflKtP0BTezSeUm0Lg2oHafiD7ehxu1y+w==
X-YMail-OSG: 5NwcDQUVM1nmpXCemtMRNg.CkAW7OoROlxllp8tyrCHbIAHyj3n4eanOkBwvCD1
 khcRDLRSedogOs3hrxSe_8wTxoeC3Xxa3mDOehZ8PSVbFl.Uq1v72IbNhQ_ZEQhYhdGmNXD3tQ8O
 CmFwaBdDrK2wIf8qdeKbxW2cly5e0hhjIIfPj4X9J8Emmz.0D43lpDyXkZCUE2zCAN.H7fTeRtFX
 GS5PuIdEsYbXFmBkoSLXR2ijrTnezLHRWQolUHt97HfnCvLKZbsnzFQ0F4eGwo8DomTOuhH6ezI5
 x.qM8TYjJfF290sEPPSYcxxBHAxEArQZ.TVX8MxaKAwRzQhERVeBaM04o3vE3Ak0EHbhucBPrJBq
 JRyHZC8f4Q2IrkmOIRbW1Im2XI61elrMxkA.DH4XRgmb0Q.MMANU6rURYPcB2Cfg6A1UeH2xyuO.
 caCtYYS4bYnPd3W56ITPkOEpv_1A5sCZrxKhWtQAMKIgAwU7ooX4cwWt5q198W3pTzUo8dTEE31l
 DQPTK3RBsgPQE5A4t0yepTOs1hZlM6ZYREK_BCHxjJCLTvrJG1b9U9qgqjUOwewJhrGnVRsL0H8Y
 OZjDW89LggO1iHlEZv1A09OLlo5W5LTdyXVuYhIdnd5hzSNa.3hKgka0tz1gi1DaGZVwGogSQwI_
 VTiMUWa0Cp8eTrLvw4yQ5hDYSxyfJOfH.IqUaSyXkgFZRVW_svxXpSjX5SvyoXFfp0Dy2_sw9LOh
 y2x3qhqCelqvhZnFdOGoAln8327_f_NyEHJRxEr7u1CFdasTMjakJskTvmnY3xDaurF2_dx33JSo
 ADWiucMtn89nXzYqt9No3.yFP2lV9TcDoUsy8iw.aV.xFeRFZ.AdTTHzFeB75Qz7gt41vM9K5_an
 __78BYKeqUIenyoXAirrrxtSSx4NxzgXWGoiftyiBwlvmRf94jjUDJwXR3o2.KvIVXTyFyzgG5JN
 9vchEoGMjRjpR5X6h1YoLhD4eQoeAmZHqhrz_BJ.WIy77KGgImLv9lyYvGvN6vFnImTbar.9biLL
 XrXq5d_YXTv1PQKFC7pqQ_8psXfRa8_x1vck6kk..fyHUIBT_F.LxW5vaOZ1BjiFlqZKqj5BvHIR
 nYgPIRgKPjjKM2fHSot5k4WF08Xdl3SgfMjsnCkS63gDODh2KE5XJ6EWhPIKPHiAQZQB7ms5CD8Q
 gTFw8Eg52fL_oDvpynWI9w1xAXom.aBvPZABUF9IxKIPkllDxORp9fkz7OgU63pCXHtyqDNIUKje
 QTan8GfoKeVI01KsUuVB39ceuWibivj_GzGuww5eBwU_xUPjTti7O5U0vm5MZsPsnMrBaPXQavOQ
 slR.bj_Bxgm1qIzYSnTaGiw85RqBOSV7YvdmpXGBS_f.9W1kGg8pE8_JH2JZYl.lflQr3j0jpiC5
 .UxMBEuByVSJFlIkdpLiv3_4ml8z5EM_WOJMqABDJjwsuuho2cAk08wiz7mXhDhr4Fm0VQ.z3Y5N
 nLLxWS3w6QFgcApOc1CWFNuHE1gN8CWIaRi7OHOKUJSu8urTDs.k7zfshH33KEMDcjWh.wX_6BvT
 dyBAPUqdGS8I7dT9_g6UUP8KPwxojf5hZa_X3Tax_IjYGBlM.3mweAuFyjd0IzZx4h4PRsHT0Xs_
 R0IbNL2hSoZVhyabmoX8rnEUEIh0dbhQ9S3Y4SFXMQ67Gf0tVjfLdy3klyfl5o4KncRG8sDXaMna
 lg0aAjt_JF3gsy9imGEYtYM6HzjQA6gSvoVIY28iY7JFYr5R9..th.piQf5oJpamHpN0djkdJfSN
 F.qJG0H7pIwzonooNfvCRtO6GkWMIbAkLDVg0Rx6.6u3IYYn0JPA_fEFSlb8ESnickbANMu_gsCC
 fSykEvBKlgdHTLGhcE7qGJTdHoNmks9u.5vkl63FPRWnhfwXLrk1cQ7mSpabgLc2Wc.hudgE5Ul7
 jrArT0urVgp0xtF895edXEe2kxP3drB7nW6qa.kBCFQsAaGMLthNFwkYRBerFRDA6bWp_Ap9BVED
 6Km5XwiBI_ZAdZ.Gjg9_BhRNJIVUXjzfYW1TJ..yDu_Mmbpm55i32VU.N2TddgwfOx7RI7r5RfgP
 nPsu3M8.zLeKFMG.dUnxNrQCnhE9SAAia0UGwWtp2QmgH9AVAxBzO42ruDMd8RMU3x7h1bz6qkVD
 keuZashZP5ERjRBMXcJNRSoOszDba__W0C54q_MmzvemCX88khdjCPIOoR.lpCJA2.v9kuOXSaSc
 twYP1XSbvsdlyvzz4I98HqRTQvM9Jjodm0rS9t4co
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 056598ec-009f-4e91-9185-80cd515a1322
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Tue, 1 Dec 2026 16:09:15 +0000
Received: by hermes--production-sg3-5ff9d6888d-hlwwr (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ad54adfc369060ad62232fc58c9eb06f;
          Tue, 01 Dec 2026 16:09:14 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Joonhoe Kim <26rote@gmail.com>
Subject: Re: [PATCH 2/2] power: supply: qcom_battmgr: Don't limit the input current of chargers
Date: Tue,  1 Dec 2026 21:38:53 +0530
Message-ID: <20261201160910.169252-2-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ce316693-ce9e-4b7d-add5-f220ae1d8e37@oss.qualcomm.com>
References: <20261116-vantage-battmgr-v1-0-7b59157377b7@yahoo.com> <20261116-vantage-battmgr-v1-2-7b59157377b7@yahoo.com> <ce316693-ce9e-4b7d-add5-f220ae1d8e37@oss.qualcomm.com>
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

On 12/1/26 4:39 PM, Konrad Dybcio wrote:
> On 11/15/26 9:20 PM, Venkat Yadlapati via B4 Relay wrote:
>> +	switch (battmgr->usb.usb_type) {
>> +	case POWER_SUPPLY_USB_TYPE_SDP:
>> +	case POWER_SUPPLY_USB_TYPE_CDP:
>> +	case POWER_SUPPLY_USB_TYPE_PD:
>> +		break;
>> +	default:
>> +		return -EINVAL;
>
> msm-5.10 doesn't allow SDP here. What's your downstream tree?

The Motorola kernel for the Signature (SM8845):

https://github.com/MotorolaMobilityLLC/kernel-msm/blob/MMI-A171WVH.21-16-16/drivers/power/supply/qti_battery_charger.c

Its usb_psy_set_icl() reads USB_ADAP_TYPE and allows SDP, PD and CDP:

	/* Allow this only for SDP, CDP or USB_PD and not for other charger types */
	switch (pst->prop[USB_ADAP_TYPE]) {
	case POWER_SUPPLY_USB_TYPE_SDP:
	case POWER_SUPPLY_USB_TYPE_PD:
	case POWER_SUPPLY_USB_TYPE_CDP:
		break;

SDP is also the case this series is about: the phone connected to a
computer, where dwc3 reports 500 mA (USB 2.0) or 900 mA (USB 3.x)
after enumeration and the firmware otherwise stays at 100 mA.

> It also has a provision to reset this limit whenever the psy
> type changes

Right. As far as I can see, the reset there only clears the cached
value (bcdev->usb_icl_ua), in usb_psy_set_icl() for other types and in
the notification handler when the type stops being SDP/CDP/PD. That
cache is only used to re-apply the last limit after the firmware
restarts. Nothing is written to the firmware when the type changes.

v2 keeps no cached value once the service is up, so the reset has
nothing to clear yet. If v3 goes with the late registration you
suggested on 1/2, it keeps no cache at all. Re-applying the limit
after a firmware restart, the way downstream does, would need the
cache, and then the reset on a type change as well. Do you want that
in this series, or as a separate change?

Thanks,
Venkat
