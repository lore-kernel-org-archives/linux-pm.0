Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796239439;
	b=383f/T9csQ0y2OIFroMcfa2Fdpb7T+If5wJmrR2VRiOpoQm9RUElO5kyNUqna6Mv6yEJ
	 cHBvjJTvB0xSbdxwM0WAS78iOaoMrxMsmnHCiea7i1GyCEuhRynf9wPb6PMXe/EAtf+u8
	 pHa0gM++XBc4y2CZK9cdfqQchluL0FDOfNZQCiEswNCM9yaoF2R47sAaBYfYDrlzS2tfW
	 150bN3RdVqqxhncSIhW41UmvExxMiX+k0joSB2r3SKyx1V0Etxl0WYKSj1VDf8o+Fp9Ti
	 McNj6iLsK9tGG/3YE0EMcHmIpxvPrlksE1KTvHK81rU0lZtc5WXJg2a+Ma5DFwdOCAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iQOtvUXn3kpOx70NCcmq4+KMrLIBpOWZfgFrFPRdYok=;
	b=btnAtxvnxWPoKpRcpNQQsPtGc6DdBFr/7+S4ukXzIAz0eidxGVE2WBVxwYstTlQy3oqJ
	 2f8FyxRwvWruGYgXj6+YyJpIe2w34yOh5HUH3ZhE6JmCSbHcicJTAL2yvkQc9llCpH06k
	 +9288zAKj7BGW+x1N3y6mKbl/m198Q3oCdf57jBiTN0OvzRt/Jt4LfSoCNpZnrdjecyTy
	 vDK504reY7uNDxtdF3BgyqcZKWWtf/cllcVSLSpXuiHMtLotjnSNIa33hQ98M5aBrbd1C
	 TKFuo5N6vEOhUGUA6UwQXe0Es42rP5WWn+28tY0hvrgqx9HFZfsNeqep4RsJEf8t6rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gm9jBz51;
	arc=fail smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5971606A32C
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 19:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5971606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gm9jBz51
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso17590415e9.2
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 11:23:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239437; cv=none;
        d=google.com; s=arc-20260327;
        b=qMVOIinRQ/llOJjtGnaHeID/ZtJO2LRZlQEakaJZM0KNdTWM50WxH+UTdnFBpXbYGl
         I+21BOSh9B+D7hYAxrng3+VTlfOncdJqXternpK238LydHQz/w1ROU1NMz2wKm4wfzbz
         g8/BxHMPCXzKFQ+bbX2yCjDhSUNIZA+fOHwk1YOvLcXILopMBImSG7YrnbplwgDwZr87
         6pLR+hqTA9mNm82KUXZt88MBcs4+RE2Dt1IFjzrElHQT9bTMCbOmZU7IREDXlm2/lGT0
         yUCSPZ36HdviuKszH1eOEloEqyMhrmn1oiLkVl5vsBIJsbMcZfvus86iT41etGDGvB3D
         bp/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iQOtvUXn3kpOx70NCcmq4+KMrLIBpOWZfgFrFPRdYok=;
        fh=RV0pKze2TSNA8llUCZ8ny5vMDS7DFDQ/9hMojbXmbHk=;
        b=hv6e93VGstWctDfyWE+IzEm1G4iww7uiVInECpcEsu7wTZ3WdBC920L2RXRn1c8E1g
         vvudIQlgbqHFy2yiNBLQuJCcFThEXblwSjul20vhPad1ihOZ7lh80lEJDR7qGwddhCWI
         zsdljxRK5J+ZN8FX0138j6BZqlEyWlmIQ/wKx6YXEc9voe6Nn3vWc7WCIHYmqRVoAfQP
         BH5CYuy08YohsU7TLVxT5NMDRtFjYNVXFTlsFtuS524YDCeHpFucojJ0QSDhQN0+ZcMf
         U9QlY1qWHJxacW1vNVJ0o5k4CyRSL+azcPPfAPkY8q4tSa0jpbZoLbjpNw8YhsGq7jsZ
         WaqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239437; x=1796844237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iQOtvUXn3kpOx70NCcmq4+KMrLIBpOWZfgFrFPRdYok=;
        b=gm9jBz51hfqW8a+yZyg+XjwSDi9Buy/kKCu56h7+F7pQxwpMps7wrgepej74sUUVBy
         3iqYaNK2PHOJm6xrtZhe4WK/qetAvZqRKl1bueyEhSO4Yg6pKlmsngOHEKxHGlPO4gTJ
         vVnzZOyHaiECL4LDZtC1UDcRre1c5YEJRPj6fcSNq+ooHKZPd28Avu1Xh6ZH7k44PU4I
         UJUWCG+Od1yTD1iGkcSYp/W3phb1iDje+ukbudV0nU9ufJ2pb3ZMs4ydOOMhh8SIf2Kz
         lbpMCZ2ipfJjM96XbiKpxT00m9Ab8SY5hzTmImBxfLJCW7R838PmnEcV4NARiSwEjq3j
         E2Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239437; x=1796844237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQOtvUXn3kpOx70NCcmq4+KMrLIBpOWZfgFrFPRdYok=;
        b=AXzJwI+rlu/RTIGYfi0PKfoJs85bDpDMY6jnNJ3NeNPfe4vz2uyN9DcxGyXlAzZ04y
         9sHw3zRsohnqLX+9URPMREdbiyRxGowVe1yVd/7C1b24IQI09ENUJ1TulbQ4GYs/3PI3
         O+tqRUUeC5JTuuTCoG3230eNzeC6Bt9zKm4rQoC/e3wxmP+EdX6k+M5u/Y705iFk9HGU
         2YoQrJ9i2AlNV65/4Vo8rCalGG20wP/q85YcMXPXcaWkBAM/CvOscQgFMH7zG/iGjy+5
         qhXyPeysz0TR6/acwlAK3YRCslADK+XGnoyLM19EtbXo5fj8oujeJX66UErL7nuQ5trH
         QwXg==
X-Forwarded-Encrypted: i=1; AL+hErEsihoLp/1g8e9W25yoSvAUyNUJaYORx+IVtdmrh8ox6Rv589cWiMYDJXveWnvdjRFl8OiRhJoCBQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rXZfgiVyvM3yjE0OF9o2sxXtueYBKrMSP9MhRsFiDh3oOntwA
	KbfvyvYZF+D8yCLefC+t1Na1DRsHHlnkGjRxYi3ao9kiFgl1nWq84HzpTofROWeQVtz7yTbc/PL
	zngOGe2tGwpfJoP5+/Y2FZjMHh5XcQH84iyzd5qpJfIsHzwuAbMYGuyY=
X-Gm-Gg: AZFdTZcGZcKI4fbN560rIqwXTD4xDWXW1I02PBnqPYn9eU5OMgZuTTckX8h9ocGtLyb
	V/3Tf2/d6/bqZbvdVFZHXwsIuFLEDsrCTSclzIQiTCRQvRCFtkGW3pssFrRmgXx8pcL5jdR4M+S
	lE0/m/6ivDWYQ3r+lATFc+dXYKmNXctuacFvaVNHTuAR8C4Taiv8OmH93s7EoaGVPbzB0F5xwcw
	2eksZatuyZ7yWtK/QeEG9/F8hgw6MkAVe8D///shlufhd3J4Ep7rRUSgI9vRYEAgORlpyvZh7wS
	bFDOlLzhKBru4RmZljCQrgHrhIw75UnV1TbWXkZQ/P0wfGzrjxFC1c/VtrUB0ZZge7o92U+CSV7
	pFv12aOl/sYBhdvKaWiOpVRMLOH6cGPNJYeULIrkKhyvxdMSl0qJyTbSs63IiYfZ1HfSj5P5iT8
	VQf8PDSulD87b+E4bVJEc2q3q6Xa7kz0U0L4tdRKbIeV/rwW6SkcViqf7ekwQ4lUvNmQCnOKLCY
	RhuL27M1tSmjUULegGeUGzjrrtbT2MEaBbusxttLGfeabotfOh62A==
X-Received: by 2002:a05:600c:8b11:b0:4a1:dda8:eb73 with SMTP id
 5b1f17b1804b1-4bb8881c630mr857780925e9.27.1796239436729; Wed, 02 Dec 2026
 11:23:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <20261201061304.2825419-10-wusamuel@google.com>
In-Reply-To: <20261201061304.2825419-10-wusamuel@google.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 11:23:44 -0800
X-Gm-Features: Aa3M54oGKmQQH-f1WxHqEVeJEVcyIISOymXR2hneyRnIV1GuFaq3QGE0f-66-gI
Message-ID: <CANDhNCqe6rSZjdX_mS9C3JZVeVcmM9Wg9S=e8VQ-sFK-YFOUew@mail.gmail.com>
Subject: Re: [PATCH 4/4] alarmtimer: Hold wakeup source on resume for imminent alarms
To: Samuel Wu <wusamuel@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:13=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
>
> The RTC can wake a device from suspend up to 1s before the alarm is due t=
o
> fire, because of the RTC's 1s granularity. This means during the resume
> path of suspend, an alarm can be due within the next second.
>
> So to prevent even starting a doomed suspend attempt, check for imminent
> alarms and hold a wakeup source to appropriately gate future suspend
> attempts. This also saves an unnecessary filesystem sync.
>
> Failed suspend attempts due to alarmtimer are significantly reduced on a
> Pixel 9 (v7.3) running Android, and QEMU x86_64 (v7.4) with kernel
> autosleep.
>
> Signed-off-by: Samuel Wu <wusamuel@google.com>

Acked-by: John Stultz <jstultz@google.com>
