Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183073;
	b=QVe9OlpRn4uv+UK/8Stw+Tk7ply4gMpJdYBK0CK/2pctXobXvqPW/S6ofj9SQ2r3sUqp
	 /nmc7BF8Y4Fv6TebzOC8DDRfQJMNSP6uE53XHu9hmHm/blyaI9nblx4yTIh6JfFw8cJb8
	 qeMtMyC9oJzerD0d/7GWedLj/xbiOx7+MipXlKkYY3D0ixsvSD4u6+qNM++kuL4dJUjOd
	 KOlU7F2rKF6tZtPCwvWNtLUV2b5Lv49mfn5Txvx3Vf4K0HG59HN6dTC2y2wzobzr49nQH
	 75rpzDTSwxlWG8u03KZ2ZRR9fmcxcK4kclPn93nb43m1HC5OP2uWqR4UmHmwY4bFkzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
	b=v0wUm9aIfzZdEPRlUF21qisvXWelLoYuMIMCcONL7qFo/0ofpipmugjuwZfo5TgTDEej
	 s3xGuLWKadC1orcP30zLIJ9ycYpw1MmTFaNxmI7RI9goPFZyoUSiCdNhGbpYcws7Ae07p
	 pPLOb2E6a3mx3i5v1pqmI5wHhWCgttGG3oHm2vJn+aegwoGEyPx3wt8mfXJSH9r8Pgv7Y
	 XA9wzh5EpHXkZFVbmG0vY2DZIxmktW7cLxv6WYrbZK5VT+MFwoZxU5f9P4vWx8MHkaVX/
	 c4CQnBHk+b2yl1BgNuotiw9He25qOKTiW15QUW18J5gKjJUPz5HDmskSgRNMbCDFC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810AB606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 03:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5981c4834so49091677b3.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 19:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183072; x=1796787872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=RYYlAY0e0L/Rqnf7ntoA/+/uU8hmDaw5OjKdtpyBrXsNs6bteCNWTOzsfRWJEx9Ly8
         dfbFy8lGUrs951dWtzISN7BxahQ/3kdzqnv7tiSXs30N3NPywWXcv0bpdSOCbx1MFkGF
         onbfWeqUFf5hADvlwqsAl7vnVNKyfcHTUnRc4elyZEm/6pac/0/WCJ2riZb9/YBTz35e
         Md0V32xSqgJ9JI/knvjz0drZ/tpYZ2NXipqZAhMETDGnF2+1i+Vi+wbvI+re4IyELpyP
         zA3xKtnIcPEGzF5GMg8mkRBOIG6hzH0QD+6N+0ex3LAynQXKxKfCQZOPHtHsr4kv7/cB
         ujNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183072; x=1796787872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=BQ8I5o/5xiQj/9hWJ77j1zackFyNa6kkBwYaUAeTG4voMpK6btKhcBBnDCDgsZ9PYL
         662iAYzP/+qvbFDYQVAp+wBtZv9z+X1BnlAZvRVp8vfmESHNKUEQm529BdXtAu9U7qN/
         jk5hBMzZ1lZiZOttldovQjIHtBqHeB/tn/R1dwH9mlk8b2DzW8nJnAF5P10CakAQA8nq
         Umkr3/DD/kUuMco1nEGisxDCVycX3CyrYT6PWmCVT8O80BayZDbL4AJOaUJsv+VC5D0I
         wC2oesab2ugE/phP7Zq3gPEet1O5fP7uNAJWNojUde3xfKB64Ux/cW2aQhhr0oUxNk7N
         VPCA==
X-Forwarded-Encrypted: i=1; AL+hErGbBhDxtt1RV5G2UbD27OD1zFfAVAlEx9f66ATB7yX3OJx9jqEJTLZVv/l/HNDKoc4yIrFP6KwHFQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9xxlUlPOiXLvB42FTvVE9GWFp7B9OISYIzpT49nBznYezjq2fm
	8180aG4of2Cnzg5DFsEGScNe1XgfRecFhCncG/Qu/P/7QBW7tCVmoc4S
X-Gm-Gg: AZFdTZeHQ5GJ/BylVI66XjOv6ARWa+a6TuBuahMYiwDJYypAXUISMx9kB3flVnB2Wi0
	Ne4k6NfFjJFn+ogz2Ks1R4nVVV6KlvxmddXWdxAigQuT4IwfPRp5xgQs5Av4vpc42tdm3npl/z/
	EpdGI7iINSRvsAV46ZJBWbDzWZAeHMk7Ca+M+JLZ1684cONb9PcXs8Rdog/F4EwCyAxofF73YLu
	e4f3OYHn62OjcZKhLRoAex5Niws64L0K3y6QJSBzrfRWAtXMFbeqCF5Ik90EKOLgUwy0iAjtDdj
	/CfN2OFJNI+wpE0KzR1FRwgUVqhZhpBNlHnBVgI3Et96j23mUVNBgSM3zrwzCeYNXdlLWDRbMFS
	Z1+5RMo3a4Vcqkkf5wx6yyn5kkGPdoAmFSjJWApIlV3uFFUEnxxpbS1Uritc4nUSIhoEo8nj+kM
	tSS5j80kexYdMp58rJeSLlI+NyA6h1n2jnYl34hO8uMHH3zRhTzbujwvzhbAKRby9uloo//tMND
	P3LCnhFNBODModAOp1JCNsqpSd3L1iaJfGGFuVt/9tE+AzktF5E2e8amKEW5kFCvjFOEfgtYiRw
	ViuGeplXGwPyRBBDce//bRrydKKZhASjeKrZxFgziaBLFn85He/wi+iRgtPBu+GXWEn3YKE1soI
	i2Mgc55DxJuzi6aj0+yJS769vZFPvURIKhEusoDGT3H9JZyJw
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr187629237b3.13.1796183072545;
        Tue, 01 Dec 2026 19:44:32 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb08csm149614867b3.24.2026.12.01.19.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:31 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org,
	cristian.marussi@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sibi.sankar@oss.qualcomm.com,
	myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	cw00.choi@samsung.com,
	digetx@gmail.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	rajendra.nayak@oss.qualcomm.com,
	pankaj.patil@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	amir.vajid@oss.qualcomm.com,
	ramakrishna.gottimukkula@oss.qualcomm.com,
	jia.yang@oss.qualcomm.com
Subject: Re: [PATCH RFC 00/10] firmware: arm_scmi: vendors: Qualcomm Generic Vendor Extensions
Date: Tue,  1 Dec 2026 22:42:54 -0500
Message-ID: <20261202034358.38384-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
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

Hi Pragnesh,

A data point from a Microsoft Surface Laptop 7 15" (X1E-80-100, 64 GB),
on a 7.3.6 kernel that carries this series (SCMI_QCOM_MEMLAT_DEVFREQ=y)
with the stock x1e80100-microsoft-romulus15 device tree.

Without the protocol@80 node under /firmware/scmi the memlat devices do
not exist and memory bandwidth is capped near 50 GB/s. Adding only

	protocol@80 {
		reg = <0x80>;
	};

gives (STREAM-style test, 3 x 2 GiB arrays, huge pages, GB/s):

	threads   read, without   read, with   triad, without   triad, with
	   4          50.5          107.4          41.0            68.8
	   6          48.6          116.5          39.4            72.2
	  12          48.4          112.5          39.1            69.7

One observation that may be useful: without memlat the DDR clock is not
the limit. icc-bwmon already votes the top step under load, and pinning
the DDR through the qcom_aoss debugfs file shows read bandwidth of 17.3,
25.7, 32.3 and 50.4 GB/s at 768, 1555, 2092 and 4224 MHz, the last equal
to the unpinned result. With memlat the "ddr" devfreq device reads
4224 MHz in both cases, while "llcc" goes from 466 to 1066 MHz and
"ddr-qos" from 1 to 100 under load. So on this board the missing part is
LLCC and/or DDR_QOS scaling.

Others have reported, in the Omarchy tracker (omacom/omarchy issue
18254), a reset under GPU load and a black screen on a warm reboot into a
kernel without the node (GMU HFI_H2F_MSG_GX_BW_PERF_VOTE timeouts) on a
Yoga Slim 7x. I have not seen either yet and am now running the node
daily.

Is the node expected to go into the x1e80100 board files with this
series, and is the warm-reboot behaviour known?

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
