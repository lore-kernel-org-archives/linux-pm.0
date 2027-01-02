Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894207;
	b=uxgfHuFsfk/gHLhPfeMF9Qr277C7NGvT8O0OmY3Vug8nGNT6EQyC5BAFwbah1yx/Utd0
	 Xjxk/S2SjuqWW+Bduv7b4WFMPnIz4IdZYSz8408trNYl9o30QOwtaoSbU2Bdxs6ODth7o
	 umrGx4ffUb9fOwlSiASaI1uP5tYsgghI727Gynak85IeOMsbGoZK5oRRHqRkipeN2K5X6
	 /5SQsoi95vxhhE4E5L/xvaev0LWpwCZyte1vix9u2gA6aAJiYQVBCMKyeuWRcT86caOBC
	 91YM1L4+wVUip/KKDX0N2lhV3SxrgUkzbnj07CIiaZYwbvMcS2gc3QZ82rzZ0CZ/7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894207;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QXe0hE0BtwTewFiQoxO+r1eR7iinCPBv6beVYTl7JeU=;
	b=Mvo9jyDXPUnAtn8dOATgZEALUFdyYBLTL82FjvRVMPrM1sZReIxdX5aAiaEILIKymud2
	 dfaTf1Sqp8itP2pPbLQI4BOUalnJkoBC39nsPFJKIoiEP8IQqoRcugdLDK6MpGdx140F1
	 ZTXpJeb3KFceqrOtTq6Vh5hgdA6n/dR0MQ1qWzw/540RmTgeRGEfIn4uykVxjuiwODq81
	 nVaCkVReixUTXvpQoPmbw96swDuUtfb5KomSmmeh5dYoLYqxiJbN0Z8bopcgBj97PL06o
	 B0wa5vwXcwd88zU5h0O5Yy0ojL7bHilqJmWfLq3sFV93L1SlrlRgnhbHFg0bI8CS2GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=Rd4VkfOx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wj09OnLc;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911ED606A31F
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 12:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=Rd4VkfOx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wj09OnLc
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BB610140027B
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 07:50:05 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-01.internal (MEProxy); Sat, 02 Jan 2027 07:50:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798894200;
	 x=1798980600; bh=QXe0hE0BtwTewFiQoxO+r1eR7iinCPBv6beVYTl7JeU=; b=
	Rd4VkfOx3lswanokUbQ+QMroGtzPqy/n6aMviEkhv5xFzxLvf7n/hrWO2ifnPOVi
	iy2itGQnQxjTDOIOirmJiu8rKST6SUNDDef7JfTcJRsNOrH9eq8dP471/G5HWJEK
	p/wZcy97TatU/B1+E9c6QbhxEMhGpPUIx/uxa/+l+/mOJP4wAJ97HPiDhZiQwH0e
	7BbtPIxD48l/jhQs6pl0R2144tbvWTdXv83uxFGphbRyrazYEL2jzaLSEljJts+D
	3xhj/rJCNTD0hjae/nQkZmGnNgtp3D00poeLKa+N7ksv7XkYUIIrFN+t6bVtIO9L
	8l5dsddAopVw9A7hZxLhiQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798894200; x=
	1798980600; bh=QXe0hE0BtwTewFiQoxO+r1eR7iinCPBv6beVYTl7JeU=; b=w
	j09OnLc2NHJF9HUo1Gmr7e4rX9jTSRe3Qpaqj3DlLSl6ZYuHs5CncHJ63mQEEa15
	Y4ZWWZczPHXoMwL0jaicnBwOAp1Mg9ZhqJg9LsUUQjceYnMBoueKYtzyt1tJaK/C
	cfLf0HeRRzO9kR2qWUPhcZJWvjcLziFnZQm6SpzzcU+Xn0plCUI80Cq++mrU4e2o
	tPw6elyUwY9J2AtOQvVB6VZHKnqqIgBel1OuSHGqO6inkqw12D2osrBRNwlbIJcO
	LLpupBhkQaiYxSWiuQ1qXAN0FUV6A/To17Ki48GMDyC1186R/yR7QDv2N0srGhWx
	BkOGtS+XNUvUl34cXaT9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798894200; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:JkS8aCtcYG00kk7+g/PFqbXhQNZ9tA3DOrSuNZCnaGQuOIK
	+PpzGN51cSOJVtBnVh7VWE7AtQoMruY48/GOwdmyP9kI87ke2+jXkEG11OTc5Jrh
	yImViDhzseDUaolJvYdphFkDDQA8dqSZ4uHLaxHS/Cu5hkqsGddVvH/vv6hsfKBn
	bR9YDmeMr248TqZQyS8XteG9gFBUpJ5+1MnNncNsWNjbsPKRK56fzgPaDeO/avXf
	xRQmOWo9UPrmD9FthHoA+wqHGsFZ3EhV2HctTSdX9PG3iWr57ufcSd5VFJg4oKWb
	TYtSEvmWr459UEtWQ26DfZr9B+XI7Ee6b9eMYiA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BY9Xo7azuTSn6qXsjgzli7X3rvBHPfuf99iTNRZUFfQ=:HK8jVUMrRsG18OtYIBqsIXl/du8jEu4uu0t+GohQnm0=;
X-ME-Sender: <xms:cvI4a5kouZe5OQ91DYllIV3tPwfvQ9elZAdgKPLccGnLRO1pxmVCzw>
    <xme:cvI4a_qS6uokmGEzO89utWlh2f4o1mohN_bCxA5-WdEaB6Y6Q8KDCwHACOruq4QvS
    JqKRSW5vw7wxm7a_NYaKjEgepZit8gNTyhDcUwITijeoiwlw4oFKGiV>
X-ME-Proxy-Cause: dmFkZTEsGgopr1RqaxMU6Lu0RNt5jciX1Iwv+Dll6J1jptSXQcWJtHx3jOWGlCRCvG1x5/
    bsidlwQJ4hOSBR4xaZ5lN4bRS9L+3NhXTiSFedrCL6tbp9WCMCrin+hamMvCNfzv/3N3Ks
    55peyx13GPVIzbuUeuAt9ZgQV4XArys/UCeZs7K4EIBn8/PSVVfx8wRz01bkUjIzBbMNzr
    z32fNuGabwa/h+hdD+H2R02ssvM5tvv7Az1XZvDm64GsnH9BLIj0MIKtJBLHRDXSGhE8y7
    QcdiwvgLkb7v85SudTmoNreplMwvH2TxbS7S4JGEGwVJd0MHaeZo2i692zwZwyDTEBdZGt
    xmPzeFfBtoOipt+AwJow0EBGd9oM5jQzekn6IHsRjt7YBS4L//STk1QN3V4BDM2OMaGqEb
    Vv55jio/Ow9GcvjcDFi3SsqVBm7eij2NWbIyXb59SysZ0Ts0FrnwcWnYhTzxkT7xAgcPSm
    Ls7Xnw8vKeEMPu6V6Lb2GT2sGOBPo90RIXjwzRJN7J5pbBQK4Knr/loFT6h5Dd+sIG0GGH
    nUuKVzeM5JoWg5vh5iP6qqTxjykadHFDQ8FO2T8hbOHS/BAOLcOqW68SzE/Fidvg3M6617
    dcvQUdbxAX6C7JB3Qo6y9OB3rmcE6Zic3RlSJOj/Gc2eGHSk9EzQ+oTsSHvg
X-ME-Proxy: <xmx:dfI4aySTCo7IFlSc56Nrn1K9LnYAWfedxJ3wp85XZhUuOUHLMvlg7g>
    <xmx:dfI4a2CEWzpxvkYO89Xnr2HyzAEVJgFtB10Gn2bdcj4WI3BLYm1K_g>
    <xmx:dfI4a5Lgs1EjSthG2OWEVte72Q3QDRyO8rOot9fp9ixbcVwp-6V3EA>
    <xmx:dfI4axCd1v6g_aK1idp8NKjSw509cW00z1m-PHmF77Bd34I1PqxC_w>
    <xmx:ePI4a4BwExaTSWpDt9oQKkAG-1NApHPxDsvZyQU8mLAy9tludnkFANah>
Feedback-ID: iccec46d4:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DF6C3F8009C; Sat,  2 Jan 2027 07:49:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AWN_UsUO6IPR
Date: Sat, 02 Jan 2027 13:49:34 +0100
From: "Anisse Astier" <anisse@astier.eu>
To: "Sven Peter" <sven@kernel.org>, "Janne Grunau" <j@jannau.net>,
 "Neal Gompa" <neal@gompa.dev>, "Sebastian Reichel" <sre@kernel.org>,
 "Luiz Augusto von Dentz" <luiz.von.dentz@intel.com>
Cc: "Satya Benson" <satya@benson.earth>, stable@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org
Message-Id: <88a551c3-e314-40ba-9aca-9cbb7ab435f2@app.fastmail.com>
In-Reply-To: <28ba115a-4665-4c61-8ec9-30af8e723a14@kernel.org>
References: <20270102110544.354762-1-anisse@astier.eu>
 <28ba115a-4665-4c61-8ec9-30af8e723a14@kernel.org>
Subject: Re: [PATCH v3] power: supply: macsmc-power: fix unit of charge counter
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



Le Sam 02 janv 2027 =C3=A0 13:40, Sven Peter a =C3=A9crit :
> On 02.01.27 12:05, Anisse Astier wrote:
>> This unit seems to be in mA*s and not uAh, as it should be in kernel
>> uapi.
>>=20
>> This can be seen easily with a simple test:
>>=20
>>      cat /sys/class/power_supply/macsmc-battery/{capacity,charge_coun=
ter}
>>=20
>> With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
>> battery capacity, and charge_counter reduces by "333170"; if it were
>> uAh, it would mean I have a ~16Ah battery, while the current charge_f=
ull
>> of my battery is 4.2Ah. As mA*s, I get an estimated battery size of
>> 4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_desig=
n).
>>=20
>> On a charge cycle of 10 minutes, I see capacity increasing by 10% and
>> "charge_counter" by "1591643"; and I get the same result: ~15.9Ah
>> battery as uAh, and ~4.4Ah as mA*s.
>>=20
>> After this patch, the reported unit is now coherent with document ker=
nel
>> uapi.
>>=20
>> Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4=
377 PCIe boards")
>
> Pretty sure that Fixes tag is a copy/paste error ;)

It definitely is!

This should read:
Fixes: 0ebf821cf6c7 ("power: supply: Add macsmc-power driver for Apple S=
ilicon")

Will send v4 later.

Regards,

Anisse
