Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006485;
	b=cwjxVeMcmiUVmLOCEn6XeZu7RnyOfu0/TfK1QLEi9M5WF+BWiMGiE7rLnbwzCOdKyQkD
	 nW2aoYmuXAXfyQeb6aG2xeeYsnvDNLkqlsuhjL0e3qMPWR5VfAxWc0euHyijoDvt9Ey02
	 1/YkbNaTTVkQ7yVcsyTXskWo93KdWVTbpVUNiM7esBXV3kCnxelsom2v8UKCN4p2sxg3P
	 yBrctrqqd6cNqhgEjxWZvrBWr2B+x6jFd3ILLBkLx5K7QrwnmEtaPiC77gAz3+hBD1JQ5
	 y6rFCTOmsCkTFoOqbJtIvA9jGStCkIRs+RTl5G/KvyKL6rWcHRvryndnn4IbnE/Ud7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
	b=s9zfEnL/IccEeTvtSGw3zK8VhqQcJXJXKDroMXz056Px6xhrwH9CznB10+IBUHRirbRG
	 V4/YZNslqLAYQhtDcFQkGdAD50Ayd/B1hRauQL+pROPA7WZDPevfovkKbkWNYwcSWcP3U
	 oKXa5DYcSHabPDlZ4YPse2gRAsC6NGx0nCgRxGVKbxP5LbQAVJejwAwQuRotzYSPW5ixj
	 j1uBRyr+USZHK/PoK174xcJBgdOgLj7ImYOOALeS/ld2ZIWGf6+LJhW2vbNApAheqgsW+
	 hpoyXbuaAToYtmY1xdv6xE7bu1fergTohJ6jlOWtaIQCAwd/i7TvHAQSv2LesiazNeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0txmlB/E";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BF1606A6A3
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BF1606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0txmlB/E
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso2017923eec.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006484; x=1797611284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
        b=0txmlB/E9+cnripnzJEuRVeOF3V6SS2CReNbJgRcAp22fI5+mzcbojT4SwS9nDObIm
         tI0jiEpLi5ucqjSiAh+6lBiwj26g2dNNoFlCR/eycB2rhJCwyQAoh/lc7dr0lH4wuutT
         s+UpvNERn9qiNKTpb/m1PNtVs/4/KVkECL3y52KnWDX/1C5FSPYXqehNId4rRFx8rXjU
         /PdZ2frWKj9BWgWO1uoOgs8fz+QcTk6mUwqgO5F40QK2TyFqExBOYxc+6O4CidofDwsI
         TWwBij1pRZ/Lsit7QOhXKLWBYgjasfvK2zUyIZL71u9p9SgdF9VW2wWvBB9ZQpQxVvpM
         +rtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006484; x=1797611284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
        b=Pl+8KZA1hJH5JXCrwUbibH0dXD/tc9345rqxN4xbCxGrGLF1hwSGD8c8V6AA0JfGnq
         xGBej/ReDhlgfnZHAYx/Qa9OjyxxriiF2/EcruK5r4LM5NUa+bJaelORKMp0BxOSLWeX
         WRgTXTO8J+1X/1FZ3FZ9wNAIc+I+kh/jVGkxk4Pc9613vRCg0fUyuxqq1wEwGpeEU2iz
         oUmrKUFer2gq5LtjbCYyuB7dqMDhnQzOidVmpq2iyae08/4oefb0mE/m1ruF+8h7rB72
         568f5Qe6UtAT13rK1NcekQ6FmG99sEj43VQFgoLsjRznlDVPmmiU+flG9EnKJqYUS/8N
         rjbA==
X-Forwarded-Encrypted: i=1; AL+hErG9eA1eCaBfhk5SGegDrz8V4mKQ5Qzq8FFjArHiUjmRujQ+QUToij6yW30LZc+q3cCBKZ4NBge8zQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwsbe3iTXKCBgp6VzJwWiFeIlzsnR/m8j5h2WCaEARV2JQTxpF
	FiuLXqCcVBv0mZuhzNVgEVpovpv1pRC8BsOwpDLfy8UD7sMtaXOeCLP7
X-Gm-Gg: AZFdTZdqNzD00+iuf8RFhLKR8UTPbTgX9ldmkZeu8+D8UmyKu+IC4XrK5B9cL/JFVQb
	S4SH+1dD8eNhRk+lXTQLGvRSoBWbIhIl5SHWRpb5Z++jBcoKuownVm4Wjm84JGhM0dcY7CuYhlB
	cgdy8vNY09PkH6Oz5iFwSOSTs1/wQ25gIo6OiI3N7twL+YrKNevE70kWr59KU+mjWkLjFr4WSGW
	1b7Q7pnfZ64/o6DDi4B/42/P6By7FP0VOwlICie/GXBtxTKa5JOeAgdBqtkdy/kZCujIwYAPn8U
	6wRBFAXxuVZf51v8UfcxVE7Tx2U3AiAJF1sdJg72lZ5Abqc2Es5BdDQtMm5H/O/FuJR1It5mhlX
	tH5+7Gj/NKXojA00ZmZJisLraX1rH8Stci2s6cdauo3ioLK67KlUaEWNUwSaXmwlhHVXo/8gy9c
	8xNO4nNN/FzFOqhIpG4yZ6OnCYKS7dpBxcFNIgUQBcN1dCPmP2CLiMcsO8deueS6NcCLNxcE7Et
	aWmDsxAisc1uHMX/6oW0O8FOZbQQ5aP0axUGHUcSWLwTB6+fBpbicbeiZaGsZX0HYVkeG1XmUUy
	5Wt3A6tKl0d299+1qlRRw2Ojx428bRPjpM0e0dHDZoRm
X-Received: by 2002:a05:7300:7c18:b0:387:49fa:acd with SMTP id 5a478bee46e88-389e36e3976mr2876469eec.41.1797006484279;
        Fri, 11 Dec 2026 08:28:04 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm11279220eec.2.2026.12.11.08.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:03 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Fri, 11 Dec 2026 13:27:57 -0300
Message-ID: <20261211162758.2939006-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-2-tvlad744@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have been looking at the same hole. ucsi_unregister() frees the
connector array and leaves the pointer set, and
ucsi_connector_change() indexes it. Clearing ntfy after
cancel_delayed_work_sync() is the right order: ucsi_init() assigns
ntfy while that wait runs, so a clear done before the wait does not
stick. The spinlock keeps the exported function callable from atomic
context.

The lock does not cover a backend that touches ucsi->connector on
its own. ucsi_yoga_c630.c reads connector[0].port before calling
ucsi_connector_change(), and that notifier is still registered
across ucsi_unregister(). ucsi_ccg and ucsi_stm32g0 also leave the
IRQ up until after the free. The lock closes dispatch through
ucsi_connector_change(); those callbacks still have to stop before
the array is freed. Worth a look if this lands.

I will not send a second core patch for this.

Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
