Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425186;
	b=XCE7QWBSXoMJKYm/OPDYObs5zljfytswGoVihBUwcb2UhjGT8OsvuSURJPzn4vapgkyE
	 LOTpRuBYQcuDDM1Ecmca9FZl59+OLIKlqbBXAdnQfb9w1yLfT7rIm8iMVe5ArzSeQ4Ayp
	 JLJXRsiTRZbYLtdFjPShBToPYAj3yrbxUYOCQLr4ArQO7fPS44gAFJDKr265Uk3PBZwRD
	 Ey9yPmHQL4n7BjrikY20hDZq4pvRMxUgVDs9tzSWb9Q+JM/T4UkCgecDjh73EP2ZY5eix
	 z2zSe6Nn5Dxn9cvok/9IAS9BlZI0yNXquHNlEA08wPlWF8Ha69RKCO1obBcf+Bf1kNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
	b=TuDcEc3Rf84JvtQFjfBTVO2dxqvmZNkookimYMh30/OfJikYAr40qIPXAmoI7rx3eThW
	 5is5lZcQbN+sM+Pm/o5FE82TbbYVAikvrNzjjz7mkOWBMrkeco01OFxh/Hp+RMMlFeZJC
	 3+trgE//n0kj3MiJ6dem+PgcLcPLhsDXotq5IafC5X5qpDTerLbh7eN+TLiTUjmAl8H2I
	 en/DPnh9kwWCLZYnxoeQrwpx5N/QxS5AkO+/V8PNfnRI3O4CG1rSpF9boUsLz3YDRyBFD
	 BTgSJ51VVeu5qfxPDWkxh7Yyv8G0+7iYYlLniVwsKwtTkhc1YSVNiwOSvwNhkgoY/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE137606A33F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 22:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE137606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw9klONe
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b00e7fa033so3019891fa.2
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 14:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425184; x=1797029984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=Kw9klONeT8C3Plw9kmaHGPrto1Nd9XfC8FCeY4nSksO+1nOLt2b8peTTopeFcoSOJ1
         4luVyyvZqtml5Ex3KoskUmSkc1eZ6TQg3tAwOCDTm9snm33xavYrh+vMs9m7KAyafVQC
         GIMyrV+URMJCZN3SKtZ9t8yUmlWzA3DMWhmwI9MAHuKDZi/rWNTKja+AR9KsYwDpW/e9
         o8T42lxWefPoWGylb6bIkensnltNL7xJk+RENBSplf6fUiyQGEN5hcBUtXjvqfdoqf17
         wW7Bh2I2NCaa1vm2YHsx2YoscbsyvnfXU+zvSgaC4oxuVZ/OifsKMXRX3nysFtD4HZaH
         0q6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425184; x=1797029984;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=plWDD2ChGl16Wol5CgEWRViGHfssXukInhiLmib+RfU=;
        b=OkFJMC91dzp1VFhEBrplvb6KVif++/fmXfy5+hcFkCIMOeGEAIlbdZpWww+1QtA18B
         nCfpu/texeG/Q6effzJOVab1rPvhrhSOIAX5PPXT9rSBFxnsoyw7nZREk6zfFtWPPo9q
         tCnsaVXXJDfUwxt6a8624QbS1K5h06sSYGFyoH4wljl9oYMiMh2BGsVegyVfqDZWOu3C
         L8K+FY++IZktdE7P4C00fd1tjESBHKKAzKuoNXMFECyuxilrfe9a3mJYBWXpN6uAdM3Y
         HSyhmmHyIchFDTMrEaJl2KSnVSGK2mKfvXgLYqJae4SiP7Zg32Z1EkvRkuMpp6Xouh2C
         D7mQ==
X-Forwarded-Encrypted: i=1; AL+hErGw7hvVziTeYqWocj88kSFiwjZQ5X63W6+w6CFwgJi75mPCSsv8Ppw0ZQBzZcziIrVGnoVqp+Hhfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXhnd5EcbcLVIW801pQoNn7CHyN7SjbFAmE3M76TLH27Wx+7BV
	LqsqrDT0qOSWFqsijxW8v1RcwdxbgG3/SZvisdwOLoRt/GkonrYPaMJb
X-Gm-Gg: AZFdTZebJyiTZIztX32HNiN3FxIBdeNmcvM5f3GYAAvjR4dYqu6W3FPIUu5nMLZ4lh6
	wX8Dw7UjjmfaUkodjC2ZgntUrXm98cah1+xxiMwHCXCEjqe4ZEaDBHbWITJhTqJDbljLPlPNEws
	10b8ujJixMnLv9ZorkSBZJHjLalIWq7E027SNPH1TqupSB1L9ooCi2KZCDN3RBVNYNVd6U415g2
	5sHxdKr86Z+Ay2y9zjN6cpu5OnqTH0MVhepQ2A/rn5QilCNnSZN69RkLZ1wADsD9NstdUDwGODL
	wGHCl4s1yghi9JT/0naYtq2NBhag1EPj8e0W2COPqfeY1F+oEFIAUy7qGPK1tCZgvGwkvbZJNM9
	iyx29gdBDNhj43XjwSb195NMXP8jInnCbkNAQrdZcBRyHfES7lFN+JrsC9yYEnnQStxF/+e1JMs
	N1zlZYoh+L08kr2MCZeJTYbJL0YyhLOw/LQ5ePqp5pUCITVxiyYvUIgjHfBrdmHSsb+82PGV/qR
	+lYDqozWfhPb62EQK8B0Ql8yPVsSRJn+YgK8HBNBDqgY53OpNPpi0BizAdfB+Wu8pnFbNGJuLe5
	K5PLg+Nj67BMLJzYfaMYvW1IUzTRtzOFVaSX+7hef7+WJOPCdPbA4mn3rHa0g84lNIkzv1gDv+p
	7TKkh+d0HdEZ1KcHg3xvr2kRtCbX8bEqiF3hS7oFtXTfSDo54/T/9oU02x3boj9XsIOSWfLTNmV
	ZTZn7xQL9p0K6CV2+suMZiH+tH8WdA48Y=
X-Received: by 2002:a05:6512:3402:b0:5c1:ace3:1297 with SMTP id 2adb3069b0e04-5c386186ff9mr943594e87.30.1796425184010;
        Fri, 04 Dec 2026 14:59:44 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:43 -0800 (PST)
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm660: Add the charger state change interrupt
Date: Sat,  5 Dec 2026 00:59:26 +0200
Message-ID: <20261204225926.630082-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-3-fffaef446932@gmail.com>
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

On Sat, Oct 03, 2026 at 04:45:23PM -0300, Fabricio Akio wrote:
> Describe the charger's chg-state-change interrupt, as the vendor device
> tree does.

Tested together with 2/4 on a Xiaomi Mi 9 SE (SDM712, PM660): the
interrupt is requested and fires on charging state changes.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
