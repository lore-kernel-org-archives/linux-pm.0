Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016670;
	b=SwW0iXYHFmKX1ttL0bZCbC7qfGgVto+UhYMqTxFAK202qxZa05ot/V5fBRKVXZGoghcK
	 lqaubqT27JoEVr5JAYPpZtSD8CIwhL61EtkH2s6aKcDqp4qoePDoNK1PVYi835yv+Vf1S
	 pTuwXUZPCF4+0ycGxRILS+muD+8OL7Dh+jeGoPHkffIXEraQgm9bwDoASHlblDgg3SxmC
	 ZfRKOE0abNH3PHmKPgkoM2sh8QnHU4+dW0QJrWTXqtTVUPIYFL5dR8ywjURV27t/q12tx
	 w+soROOTe62s2WqvgBP3+NnTmGaFfHxc26GZQ2YcZiJ71S84LKaNJEVjemxL6b4TK9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016670;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F/ZKWxwkLaNB80jv6Sm0FuCfEDhTt0sUiHfKc0/eD4o=;
	b=yv1ZFo3ab+FqSCeAPNn8A7rhU8/MnUeziPu9G08zPst30NY5zDLjNIydZrFgJTCAGAmn
	 BhQkKnBUFRAu/4ZAemdHXzQal+yAPSWGPl0sg7ymkwkyDWtTnvIzAr2vuYV42jj2y6wmf
	 vf80daYknzHotR1+ATsAoZ76+8bQBiAvE7ApA+nW0ypCQWvaUyeM9IK2fmBEKZCpyewor
	 d95FzgJDduhVHh1SUhY90Meyhc/d6we/BZMK8oRrlj0iSamd8ZG7+MnGGG+7mR1O7hI5m
	 A6sLvAGq++mgIvApCy0Ph8PtQkqNmWtQ0wk6oUHB+RNL8QonOXSlGxwKuEyv63hUxFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=S1ymVFQz;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B09606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 09:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=S1ymVFQz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798016666; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=F/ZKWxwkLaNB80jv6Sm0FuCfEDhTt0sUiHfKc0/eD4o=;
	b=S1ymVFQzm6GtznW2MFbkFN+E7JY1fENilEr6GZ8I1Jpj90y7LJzCJux84CfVyFSgv2aTUFpzimq/f+SZc94UPoMB8ZTQCmJdOi8wm9FzBFu/6EWh1B9FIK/sMIVE0bVxnAzonY0d9svg38V9ZmI29DmjQWazoV3BQF740pWDGYY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIF.0Oq_1798016655;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIF.0Oq_1798016655 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 17:04:25 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: viresh.kumar@linaro.org
Cc: rafael@kernel.org,
	linux-pm@vger.kernel.org,
	ananthu.cv@oss.qualcomm.com,
	jiangtianfeng@linux.alibaba.com
Subject: Re: [RFC PATCH] cpufreq: Handle tables with only boost frequencies
Date: Wed, 23 Dec 2026 17:04:12 +0800
Message-ID: <20261223090412.1460511-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayt6mQZJM2_zsfzl@vireshk-B250M-D3H>
References: <ayt6mQZJM2_zsfzl@vireshk-B250M-D3H>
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

You're right. I should have continued the previous discussion instead of
resending the same patch. That was my mistake. Sorry.

I do not have a confirmed platform where every OPP is marked boost/turbo.
The all-boost case is only constructible from the OPP binding and SCMI
semantics, so it must not be used to justify the disable semantics.

There are two separate issues. The generic helper returns -EINVAL when
boost filtering removes every entry, so a fresh policy can fail before
boost is enabled. That is different from deciding what a later disable
should do.

Would you prefer to reject such a table during validation, or keep it
boost-only and reject a later disable? The full-range fallback I proposed
does not provide a non-boost QoS ceiling and can leave the target
unchanged, so it is not sufficient by itself.

I can rework or drop the patch after your answer. I will not resend it
before that is clear.
