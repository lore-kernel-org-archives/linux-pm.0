Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565135;
	b=EnaCKiZQNQgTMauMwPJMcjXyYv4rRFVCmOFN1zlO/4rukcVVjFxYqQd98vczbL13gAZh
	 XhwWgS9Sh8yP56k7j5E/yJgroRMN8roIdUQA/7WRKWDLhgbieCGeQVOuZ+5EnpKWOYbuZ
	 Fyklcjy2VHJhyhGkP4hhEcKp885U3xbzmWj0jluoJ5zGh62VRhmBMWzsKMxR485JZLgvS
	 5wQnuDbrOnY4xO8m21nArKQxx8JusGNxv72JLtwBnLyhogzhi7wqTe3gBHIXBPEv66YEh
	 EpyIjm0Etf9h3EpSGzeixWBEDRBNGmPVVOevOt8zi/nNUxqA9LY0NUqvcBLxILLC6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
	b=YB3aeG4aYkFOHzzNQSM/b/+l2lJrdteuBfMTUMFFBDBT174Qo4gZgaFjs3eOvdEkyPt4
	 v5M0oJ6ujGdB1RldnT9GO9mswkdTxbuRSwEeyiI0yzuvZ6KSJbMiq5uRbAph6utbOaRCG
	 VleZWM9wAtmQE/MiTa8/lCiEj8oACouvDn93KVtoNu9/pC2+Sdcmcd/JnQ9FT8TQyhYPs
	 LnUtok7FcwLwL0ydvuMHsqAQ5BGfMEWnWHX++Stoem+E24F0LR5+UPaRYe3/QPKgtAM9p
	 yc0oaYYqJoCcwJ5RQbpcOr3dp2gRCW0k9eaWY1RIOold/BC3HolSWr7huhQUHDIjtvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bju68uDJ;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCF5606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 13:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bju68uDJ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c526cd606f0so241504966b.3
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 05:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796565133; x=1797169933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
        b=Bju68uDJlkrLCQ5X6sc2oN/aEKZxBPaBliiJijuqn2svjGfm/yQpBdi2Bo0/9UV1EG
         SMA+IRMqiK+aMH94ZEx2Wz/k/ymY0kUSJAERT19x9pNu1BfvCzeqF16wsUs8fs/icq0p
         muaUVgql9+FJBeXHsunvp5JsHKx1qhadXsU7ROSaCeu6hW+78ITl1jGfCRqr9h/B4u5q
         3B20mPL3R3jRvuQPrw/AxhdoJn8z0S7NOYNklVgaE6CUfsSNJh1ULm5GKzQkaA9ofnRG
         r91A7YJsQlRzZrncE3fVbNdhMObIq9DDxpwHJDFp5EIh4ja9vEC1FEkyjUzD3YcDj6D7
         aWxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565133; x=1797169933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
        b=nnBerDmv39uftvxbC3OOFY0Pf+S9krRoentF+HVtaeG8hW6T8OARsv/JuWGxcLQ36z
         u9ZfjFseNr/VLqB3r3nkXI+FBf8AglofRji4MfXjQgyWH/usnphpj+/Xi3YU9wGAhaxY
         5oDY7lML8Qz0uD7TM9FiX/WRNemYB6XaojuB0m8aSWyo5qeKKOPCWGbUSFRKQf7y36ZP
         U/JuKiqm38wn8BeS+s0U/pASWjICbTFMN8Pf8pfVOr3wtyjtr8RXspnE9cSekgeoAy3O
         jUKI/30tmob0rDSZWkYh3pD+V2W/f2YKvncxcUu3ymuJ7ccqryYgj4yj1kig+/swGEIZ
         eKcg==
X-Forwarded-Encrypted: i=1; AL+hErEzRpcFRkLQ75AKdxKOnfJE96wiSq6X6M6sNZ3Ni2aXsFsY4bkh9RDaaYg17el84EgiZiHunm7BLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Lt9xOgHJmh65QW+8OJ7LTPJc4b7UgJmpqrue+dSDOFJjH5E5s
	GR4mEnyJn+idOvrmJnMpEMivVUzHta0xylsz8WD1D8Z6vYMmE+PYqlpiNU8LIVglKQ==
X-Gm-Gg: AZFdTZeH/S7Inq/r7acTmTiIo3PEqNwXWnIvrMnKvGLG9FM3d+Yx3x7xozWJvJZPLSs
	uEeA15hft+XV4QoY+6q4iK0/ga9DsMQQY8g+xV2vpgtnKKMMgh7a9pbMTwwkLVuGngXKQwBDT57
	woSsrnqsRWreyQ1PPHGhG8UbC+mihNjkrBKD2vyGBGLt2A4SJIsa+EVLUKfmji0iptOrADbWf30
	olOQBX+uLceLDxKnFwx4IvNECjaHUp+8e5hRwx2g1w+qdMpuhY2J3BFdqXieMofU2BRWJJNf4bP
	JVdqYQFk+wwLk/wAAekfndS1bdquuKQ35utknkIuWaaZofbLemg0LJn6Ysu0uwZ9UzAdLfqUbO6
	VHqAVSdj8FQHnrMFouQe67SN4KOsJrXTdXEBHEPbPQoyELPh358sYIDFlFKHGpZkQaPtXIjiH1B
	91qZ/rN1zLvxTBDnhdO72sCUikyjLICb/Kr/e69wYdAY+RWxwJjT1lD6p7EHZD5Kgw4u5KjljUu
	nC7yhiogfDXdFgyA280c9cEpQr9D8K6cEWQEZIpTeOY6JyARMqD5nA2Bt4J6uU3LMAjPjesXs4J
	sNF+RQQsu4J3K6JIVVgkS5VFxohLpk3SFuknTOk/5+oHlcD0kEFSDP3uEeVhS65G8YMKM633Yb7
	IA5fVfzHOQSGZGEVW09exI+tE7nBnjroJNfbyhvv6dsDeeNVxrZ8aMW7ObEFj1XqtW3Geksirwj
	sAEg7NgaOMur1oKClO3n7kL4bZMcqy0jzf6ZZzvQh/f1TkIwrA6fAL35eGsDTDiylesYQ2gkMWF
	UDlyWt202o6Q+3IpwONZWPPMHbR73cLqlRqygky09zaxgsQkxGGPdKDUS15GhuxTiobUvzRaLtH
	GpgFPasAVFAM7ZgcIZCefzl43PhI8SLvmj7EiMJXXnOf5U8sX7QnaC6z4MOZz6IN
X-Received: by 2002:a17:907:3ea0:b0:c50:aa10:d888 with SMTP id a640c23a62f3a-c52624bf93fmr405566266b.40.1796565132916;
        Sun, 06 Dec 2026 05:52:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff98b.dip0.t-ipconnect.de. [84.175.249.139])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm338142166b.43.2026.12.06.05.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: lee@kernel.org
Cc: amitk@kernel.org,
	thara.gopinath@gmail.com,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	priyansh.jain@oss.qualcomm.com,
	lina.iyer@linaro.org,
	edubezval@gmail.com,
	quic_rjendra@quicinc.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 09/10] thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
Date: Sun,  6 Dec 2026 14:52:10 +0100
Message-ID: <20261206135210.3803328-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195529.3063246-10-lee@kernel.org>
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-10-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 03, 2026, Lee Jones wrote:
> Drop __init from ops init callbacks

On an IPQ8074 board (Xiaomi AX3600), unbinding qcom-tsens and binding it
again through sysfs oopses at init_common+0x0 on 7.3.7. With this patch
backported to 7.3 (the eight callbacks that exist there; 04/10 and 05/10
are not needed on that tree), five unbind and bind cycles complete and
all thermal zones read sane temperatures after each bind, with nothing
in dmesg.

Tested-by: Julius Bairaktaris <julius@bairaktaris.de> # IPQ8074, backported to 7.3
