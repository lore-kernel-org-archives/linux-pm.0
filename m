Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890311;
	b=j+HBRuLkzRCli2KikxH1XNX7T+Qo50B4HK40t1DGx6IiUpDIMBPNjlDCoBiE+mDSie42
	 Ru6yQULISmjSsEal1nT1/7MM9HqimnCKu8VSL7oQUStInw39+TNNNYx5mGVoaRUMM9Lmj
	 g6vIzIdBTaAvc/PLYM8nlfmBtmTS4AkUFsE5VnB8CCDWQn/OWV4WgKhUZ7yCX7KqMxO6X
	 J7Ik+CjFv/84QH4F2G8Ftp9brkro9S1+5V/Z1jKQEG9gkNmLsAIF2IJbnxDE414ZL5WpW
	 bfIKO9ngAbd39aOH1oICWva0Wj2G/KsOqrHPBYsbPHj9f4pCMfWbnUH63b+il80/lEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
	b=BqH41FTDfBv5iQsuU64UQw59AUe+dONmKQ9P3X38dC7WOUNt9GR9DwzXy0ePMEoLDmxw
	 MXy8SGSrF6++Tc5WoyIfegEHU0uR6Jh4Kc0QCTNZcXfV8J4o8JqZsYUUw65EDwP5VpHLK
	 jMDYkEXorcUAjdYvo1OGum3eAJ1buHUTULJLVo2cX9HYPU8spNFQJ39CEbS1cWKLzMtLm
	 GAALCx18AwGRk4lb9ApJoAybwgUEVKh51RfEGK09Y/sjYNJGCBipawj0Mvry1e3wr+GUM
	 GTpgtwd7znrMphKLjTNxY75qPBdflcEArDh5WhtEk+DM5Xg49khsITTHgZuN2MsYcow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqX36nsB;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83578606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 21:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83578606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqX36nsB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec5c465e29so10610f8f.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890309; x=1798495109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
        b=nqX36nsBGNTRNqgcocpwbMsOGdEHI2pxyT2pc+B4p2uzT+kQvBoMVjzCuE2iZ8rnry
         CeYT/R92Lee5wMHv3NZOSsi6HqsQKXRv5HdwjNZ95T2x+7QH1xbIhQFZV0pNp9SX89XJ
         iaUu0wXpFu3JnFnlXQpZCABNOXQkQSV084N+lMeMHRX52tjF3wFM6bV9uYjwvqrc8ryZ
         VHSOVv7eVzRWF32NFF3Lx1cafGX7pM/loraSpLPXZUGAFp6w9TGHDl1nAxDWAyntx7OK
         lqfxLEPHiMbMtF93PjDyQE+rhEkoKNvTfYfuLiM6JXcOESVI/jc2c3ue+Y4HpGGmrOs/
         MVQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890309; x=1798495109;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
        b=LHtTY320hMmfBM9iKpPXlAOclT7pflZxdtFiW2HS3iZ4trS0vSjXypQimXXkOK3/o7
         TtroAu2kyAWmUwoDbFQRn08HBjydjDptmvds9gK4T1lIi+APqyVTsoM9pzeu+WJHS2Xb
         xEG9T8bNjSMExsq5s24vcM7wpwqSXVSq/XV2n5Y1P9h3KfA2UnVQ/0JAmifem01EsFsH
         oQv4Xs5ulldGP/VIpz/I2YakwWts5TM/Yyg1EUV7x79wwzJXV41qnfFTswARwegmj9Ss
         TbRuUeAx7V+ojfcE0YMtzQQ9XGuM+lo201k6HktFmgVFGZ44EUay0K+r9/heLT3UIp0j
         gbkw==
X-Forwarded-Encrypted: i=1; AL+hErFRA3W74wIb3FKBz3N84qToyvZ3aEVx/LwXTk8/CtAKmeNpXrHFE/B+wwlxkiUUjz8s9x03kn5ndQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVt9h8BjBvurTQIpMqJ0SWVUniCjFhQTnzUVw84eKdMU3s+sXx
	55tFUmiSj2njgyo5FRPpaye3iQ/WQotRnRLj3PTNjVNmslz1i1/R6AEz
X-Gm-Gg: AZFdTZeAqnfIbQnRkj31plCi2VSCqFJrhV+dPScaKC1BqG93CMopSwHKk51BctdD484
	a4AbPT63GBbDpeqqUceaw0l1OZfHlSPz68gfmYpu5CO6ztkA11V7H+SWDuEetMgp3vuaQN/AVJY
	GznJnG4v+L+ySKP/k9C3qVMFId7hd0bMHKXymk+i0TLVSXLsyWh/yyaHh+oOjUdvWG5L8Qs9mIX
	Dfz2QxpYzHDpj93E1mURqNdNQobtCWLE6XycMfbFZGCW9Y+rJdxW333m1IAxp3Hkd/NlX/ASSb7
	MwMLTuN8ivt1oiBkzQmWwWxc5ZwdlGew8zKCtvn9f85v3FAfq9kG0ZVzPhJUxgGAbGRqy0NZTYg
	k64PUqqE5CbGlvCVo612Ecy7OsivSCxOHXAKy7sJzBM4HGk+ewAKSfVLKQiwtnbJh3PnK02V+qs
	O5G03yqIrTvGFM20RSPgMa7sZKQWtkpHMC4x3XCVdeCSS8oD8id/dWdUZEV9KU/OgBHQG11mku1
	vUfCY0hG6jyxQVCe1RASJCWLDjcUWXdJwzMmuKT396tM6/09ADpY+cFWJ61JEemCCRaOPjrD1+z
	dog97D8bDfRqk0CplSQPfQyQuA+nPA8XRuet58H3tpw1FT2p6EWKOq+qmiHzngQE4z6MGSmViHu
	jEKkNTglTwSTbGrGp1H7THMjA0ejDwhkzoIM=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr2276835e9.1.1797890308682;
        Mon, 21 Dec 2026 13:58:28 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm250750465e9.5.2026.12.21.13.58.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:58:28 -0800 (PST)
Message-ID: <38cd6264-ead5-4fd9-bbe2-1bae1f1ca055@gmail.com>
Date: Mon, 21 Dec 2026 23:58:27 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] power: supply: qcom_battmgr: set mAh unit for SM8350
 and SM8550
To: Sebastian Reichel <sebastian.reichel@collabora.com>,
 alex.andries.aa@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261119-upstream-qcom-battmgr-fixes-v1-v1-0-ca83700c08c1@gmail.com>
 <20261119-upstream-qcom-battmgr-fixes-v1-v1-1-ca83700c08c1@gmail.com>
 <aw-B3ZCYplTAPd1U@venus>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <aw-B3ZCYplTAPd1U@venus>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Wed, Dec 02, 2026, Sebastian Reichel wrote:
> You just change the default to uAh API. While this might work for
> your device, it could break other devices using SM8350/SM8550 with
> mWh instead (IDK if that exists).

A second data point: a Motorola Edge 50 Pro (SM7550, which uses the
SM8550 variant of the driver) behaves the same way. Without the unit
set, charge_full and charge_full_design fail with -ENODATA. With it set
to mAh at probe, both report 4365000 uAh.

So the firmware reports uAh on one SM8350 phone and on one phone using
the SM8550 variant. I cannot say whether any device of that generation
reports mWh.

I ran into this independently and posted an equivalent change on
Dec 20 without noticing this series; please ignore mine:
https://lore.kernel.org/r/20261220-fix-battmgr-units-v1-1-91214a32205f@gmail.com

Tested on v7.4-rc5 plus SM7550 support that is not upstream yet.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Andrei
