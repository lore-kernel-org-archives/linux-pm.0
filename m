Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425185;
	b=0awx0bKCc0DJl+albrUt8lJ8vQ8BkxV6c7vRwztB3yoYvpJHlM7QRoGxKk0Hj/cp4oS8
	 W8ZI+qd0Vck4tpepWFKXuA4FsDO/SIFjLZpGQYAK25Cm1pImKw0eG7g540cai8kZY776h
	 L6xA1sUVBgVb2PvsZpq0MyC230eY+94hDiwU3xh9l3EQu7rGCklMnSf4Z4Czp/OE9q20G
	 XtfJ3Kmode5t/LTMCUrqZiH0VKAOdw4dwC1SXFnR3otKZx6GCUfMj5cWEKPB0qyDuzVoO
	 V/wpZxkNsfzWD0tJ6qc8zFA03SomSmq03gvtfsERvG/uCoMFwqjCc4rDvly6zc/s9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
	b=sDC2OYAMSGbvXMCtLrboaDT8ogtckhxbvW8EICFuTfDiw77kJDfyidfGDtCwWSibRa/z
	 dg21+3k5oo7uMo3Q+yoKChEtDvpa76R1NtUj/4Y64/Sxsm+Kc+6QQouu5nIDUFaVPH+N5
	 iWflxYBos3LCS+tAFmtMYScvNzMB0Je7PCsM5dY9PzCi3RflV4XfCe1GVFGfl2/AGH4ul
	 dzbXvtiArj64zjo04GWfq5N5BBhuFoe1tadUV1G9UTFYgYR9zXwGqorAItHqU5fv0jTI9
	 9pqn1mXQVfNv0w19GZJ6bjjQfIuzEXIvfebEV5JfvYe8VvOmJZ7X6m+jR36yVGW3nyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE475606A330
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 22:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE475606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afebb70b8dso12202021fa.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 14:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425183; x=1797029983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=cQG1rl9CEpvSN9lEdHMaR1xXyLPifUylqyTuu52nsIcsAB1l6Qr5bA2C6IooguDUD5
         uExrIPS5dUKJiTUxUOQHHPdX+m5awHhOSjQWiimpHfkljWo9p68B+KQsJtPIh5pHk9uB
         Yw0DEe/TxK9po68ac/tVqs2DPoqF/gS+rXw/AMSgIhCQwqtIs9jRkMZrPVKRw19z/kzl
         h4rUZDOkgnWmf91nEReMm10ONPG4yoTGFRe3aO5p0MaSl0Jh4GYPCDGY8xPSQhzpnGsj
         cvNc+llkenBB5o1PJYkLrXF5I85L5PLcqSkJvZiHsRdljVPligQPCn7LL9S75JlRI4if
         0Dng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425183; x=1797029983;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=KFBNVeUqFNfPbcpu/RK6+IqBthN7o0OjpSTI/fd37MS9PioWDoT6kmS1y/k5eicvxI
         QBbcweuUefu6vaiKAIVwKSr0x4thT56t1Marh63ioLx0F1ujlZlAaCPNJq2WJSCxgZtC
         4potXbTZSK7KxfMv43zf1LIgNEc567RPZGfPtGMsKKhebYPIN9nsOtckjqhp1vc2tOwO
         jxdFR/HCkViojw7pI3KVJy9TWX/yWsjI1ftI9W3+FB3o/osPu/DvwpH/dgKE42bf/5Kj
         ktIFqZLTBTnPh/M50XGEsSEFQkobvHRY1j8BWem6PxOJzaawFYrwVyQ4eruWlRXwPGZL
         8q8Q==
X-Forwarded-Encrypted: i=1; AL+hErGvaRIOZJQMoFJW67Lb3w+4iWrcdHkSEAPLBBGxaGanPXuHvAvqmD9m+nZuRjZ31LEeG1W/My973A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGHDoRzbO3tIdKCgJ4od5TQwBCAWvFaXbdWzlDecRC8f7lbq1Rf
	rZo4yMpBvvUbalYQfKfvDNMTeEafD4a7lMgnU50uZGQMgjw1eZU0h+dq
X-Gm-Gg: AZFdTZcbthQ6tZx7sd+n4zJYiYZ28Opps6UmcCBCABIeIcnbixx/fXo88SecV+mLdNs
	LuYDbQ/zLBWqIp2WOdzcuFs6KlIdcYbpFEvzzn9MJDxCHD3ffXCXtxr/ZY+tKu11kcirXgCUcdI
	fbffRtkVBHb5+elj/nbm+Oa2QLagkRkAMJM8gXtLKe0Jq6cQcy6tl6LyKU9Dmy1xjZpW/7NB68u
	d7keC7PRkQg9Uj9i+eSQFmIEVbzXSMyqQWx7k98JiEtHWu1vtCnhE0LVzadXgQc54ZV9j0xEgUC
	aGKE7iRXFPZXO//3nZEeTWq+0owK6owDoBpz3abWXSEoVBU3iiWDai4zBO1mQX65XQHeePEqTxt
	qOWbT4qjHLoHIt2MhFLlMxnua+niwAIlqbx9LOrLcsBYjgFNOIuI/r5rMBHTP99bIn/EdqhQxdo
	sHk8FsTU54kAehH1CxmXAzqGJ1QLdKADfYq87UhuNuuw2eeah0M4l2M5gsHJvHejoQnZ9KuoNhF
	Y2PU937lHgxg1NTc3iyjFVE1s4QSK5FEpe0LmAu/2Wwpu6dnK9HnfXslYPVBIUaJSggsWC7kZnG
	vsaBkvlG+7/HdNFA2E0bC9nGFcT6PXL3j/cfDK1feYHYIYNgpFTPPbwHN6420vqIbCtoudnZKQf
	UQleMsRHxavLzSXRX6nzxIOxYwTj5NNJ1bT7fRGz6itUFHzur8mzVmqDAvMotzWfc16s89zbqEr
	3Cwl9X1+8+81T7z6wso7Nd3Z7mpth2f2w=
X-Received: by 2002:a05:6512:3a90:b0:5be:3c86:f24a with SMTP id 2adb3069b0e04-5c38622a1d4mr942981e87.53.1796425182740;
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] power: supply: qcom_smbx: report charger state changes
Date: Sat,  5 Dec 2026 00:59:25 +0200
Message-ID: <20261204225926.630082-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

On Sat, Oct 03, 2026 at 04:45:22PM -0300, Fabricio Akio wrote:
> Nothing notifies consumers when the charging state changes on its own,
> as when a charge completes, so they can keep a stale status.
>
> Request the chg-state-change interrupt when the device tree provides
> it, and notify consumers when it fires.

Tested on a Xiaomi Mi 9 SE (SDM712, PM660) with patches 1-3 on top of
the sdm670-mainline 7.3.7 tree and the phone's device tree, which is not
upstream yet. With the battery full on the charger, the interrupt fired
when the cable was pulled, and again about a second after it was plugged
back in, when the charger went from "Not charging" back to "Full". The
usb-plugin count moved separately.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
