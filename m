Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509331;
	b=uAHJG98b34V8OxDXmp/Tj+RDC6sVg2l92jwJ4XO4e+pS0OmHrxLa3VGJRXxl7yW4Yz9X
	 SAj0DvzEoYaPl1OSmrVIrGEKUqyL5h4SZdHUKZ8/8VjVkdXkDLuKJBNv1GrZM/yhGBieW
	 gN4AnzNAIK4IBkyu1PzuCbrHuUK52L88Pn0efJQOL/PRMQQWW9KrjGu68zElVNIW/bVFe
	 avoPDW9Ss5X9DWF6sEyr850OFtNPhMygINS6U4P3ISAnT5o5Ek2uXEG7x05D4IJtAgju5
	 laM7JQ67kR02Io3FdI5UYvBXlM/xFNb/yj2dfO/Nh74+0UnWgdqWS3cBYTsfADdmeTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509331;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=KzZo/NyXPJyr+Rzz3fNAVy0RrLUMZasrajgHzkpfzA0=;
	b=LB2ApWyBNRcVpfG08K+mgCKBXw2IDar99eXMD63eGnp4FDo04HNjd1BhGBVmW8NuEoTU
	 Jyjd9oeejwmrm+RkBvjKjmmceJs4MI+GVndya3k/T1w6qzExUr0/R1RgEuzVRM73Gbq5B
	 oHIcj6wziCRCrMS0QCRPzAoHt1r3yQQ2OioaUl0c27Is+Kg9adYJenWJvO83l8BCeZzcM
	 LlUTNwVlIYBt/qFTVnQ9B/vFSjf2RSQ5VbtT+0ULHdM5DRQmsfI1t09Q4ko0NHoSOfaU6
	 AR57mSs3zfcmylZM78CSjbm5d5Albf2sNo93Cxmde8m32lwIL+omNNfZuX1f3G7X0nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC03606A332;
	Sat,  5 Dec 2026 22:22:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 191811F00A10;
	Sat,  5 Dec 2026 22:22:11 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 9067A182061; Sat, 05 Dec 2026 23:22:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, 
 Weidong Wang <weidongw@illinois.edu>
Cc: Andrey Smirnov <andrew.smirnov@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128-kbug-l100-v1-1-a175549834af@illinois.edu>
References: <20261128-kbug-l100-v1-1-a175549834af@illinois.edu>
Subject: Re: [PATCH] power: supply: hwmon: reject writes that do not fit in
 an int
Message-Id: <179650932957.293755.3703596942556909412.b4-ty@b4>
Date: Sat, 05 Dec 2026 23:22:09 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Sat, 28 Nov 2026 21:17:49 -0600, Weidong Wang wrote:
> hwmon_attr_store() parses the user buffer with kstrtol() and passes the
> resulting long to power_supply_hwmon_write(), which stores it in the int
> member of union power_supply_propval before converting the unit:
> 
> 	pspval.intval = val;
> 
> On 64-bit kernels a value outside the int range is silently truncated by
> this assignment. For current and voltage attributes the following
> check_mul_overflow() only sees the truncated value, and for temperature
> attributes there is no check at all. Writing 4294967297 to in0_max, for
> example, is accepted and sets VOLTAGE_MAX to 1000 uV instead of failing.
> 
> [...]

Applied, thanks!

[1/1] power: supply: hwmon: reject writes that do not fit in an int
      commit: 96e000d752ce8deb85e99a93d56bc6307cde66c6

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

