Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795962331;
	b=Li4CywPuHKjRBpW6YC1Ekmre3K9iolURBCEM6wxSYk5/lLSdtMdL2VLh+vyR0Ch/698S
	 6GRkkF3PuEhiIcf2JBcWCvS+Eh3zVsej37QIdRs15djejWt/woiQPi5XXKm3Bkx7n5duj
	 UqrbDo4fVP2LiIut0xQ0sdt9ob7hiyuykN3VXw2z+2RMaM69acBBbRvdat74rtCgQoEIf
	 OVcUU4DWt3XY1C85XjhvjntBu2VJjVBDoLU/gFexTS4oTYyyv51EOHvU8AUDSlZGMdmBu
	 PsoRNZqlOS4USfqRgewzl86pACEPPVglVgKj7C+z9aseDw6EpD0vEVq/y5+9j9L4xMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=E4FN0ujGT9rzj8WF8h82AuyGjX5OFQVheZ1TtiFkGhM=;
	b=bFIUeCNu5r3tXP51CT23afrD7rmHfUNrgHN0XuhEglDgUpddyc8qLiAKkBczQ5cokvjm
	 cVFidx1aaXKqyjFbaw0gDE4WJ5speLfhrTxTVfJobcGthMsdiFadDW4m9FPLYUgKVrJ7d
	 FFVhskJrN3xAwksDgxge+xu1eyHvBeSWPcGcVnoPCYjP/5XCrWxBQEYVtbmDm4qgnbDO/
	 UMbidFZf3oxOz4fhDRgKVzaTB260UV9ytKeh6z/byhizl0eHhdb1IE3FB9j8gjAQ1UfNG
	 FXwK14Rr26FFRZrVyJi/HxpEmgkTs1wiMotTRINxmNMtKJ68tZ83cqBBf7dtgPyo/9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3Zhp3QL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDB4606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 14:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFDB4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3Zhp3QL
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9495d543b91so576844185a.0
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 06:25:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795962330; cv=none;
        d=google.com; s=arc-20260327;
        b=BOiy7UQV2aLlqbepykOfG/gq32weMlH5TRYjChkN48qmi/rLWMiW5sKuDNQgBmQBFr
         NNMAsBjGJO+eIGlC2yG4FW2vUgb6vPCiWzIrPIB6E13XMl6TKy97MPv81wnEMQoHGoWC
         Le0B2CPP3PfZvNkKFbzyVFrsUUPTHJy/vfrBUTPH4NhRdqyRuQcSbXqCCB9ynYfE3Vza
         kqJ67fW7BD+Di+u1gmDT58UNExGeiwt4Z1qpQx608/pf7caRmz0sCtIW2HnLoMbk/VOT
         jtQy2FaWOohCk/H7WqzFXkzbtL6IjzXRskkLc6AUm08lRQ+Lyhn+CW098U+2jQwsAsAT
         fvng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=E4FN0ujGT9rzj8WF8h82AuyGjX5OFQVheZ1TtiFkGhM=;
        fh=PHIJHMXGOxIc5UkdXR8C/8dA7VMyfmBf5NYNXHTrvF4=;
        b=qTuCiZpKad3ToCbzKA5P0POv5QdaZolhPoYKzu7p4HRUnON9OmVmV6bkx7qUFgtZ23
         a6wE52SytL27Ybp4KhpTWJRDXq/CyTp094hDorxkbIinX3S1fqHgZjFcew4ppMj3Gv2j
         lUewxcpCmqzrwEw5VwhZM1qrFqPCD5w2ukzSFEH7INglV1XhWNbmmsR2BeuxONVSao4+
         ADOpq6rQN0veR/K5l+W+OJpT+I2ojlXrxJP1GS6AO3T9OzJK0EAZu9BT3vkIQOKUd1BH
         olZ3GxzyxU3zo1DEpM+RLMYDqJLJ2TrGWvq3uXqkkIui21m2S8NEiQ6yPwhjQNmLS6NR
         N7VQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795962330; x=1796567130; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4FN0ujGT9rzj8WF8h82AuyGjX5OFQVheZ1TtiFkGhM=;
        b=n3Zhp3QLQVk6l9lAAAO1IefdGJ5Krigz4mIPZrDC+R5kH08G9BCffV6Pg9jXdGKwrX
         oUVPyl+bWwX9rResQdlGsQpYpZ8s+gtk6/4uowjixxS4pdd/Eanv6fZYHkziSJ8p1uy3
         EmkNS3lHiYma9aW5p2EnjMH7H4ZrkJyqLYFUzdv88aZ9O0QrglzR5pQvchgQd8NpfJMd
         G4HkQnwXBnRCJYUgQ2eOXCoCgkny02zT54QF+oeVw0/z3hAydhgGqaNURINs8LKWtpvm
         2xPqMow9hs67RfMRnz2Me0cQEEpF8VwoyDP5ucC+UhfSTbSJPo8Vmt6gGCj/w2H9AHOk
         QbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962330; x=1796567130;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E4FN0ujGT9rzj8WF8h82AuyGjX5OFQVheZ1TtiFkGhM=;
        b=ZjFI08+MksFnspvjkCevLzENoax3iSQz9UovDbdcXcFCUrNB20cZyeid8c7QVANFqJ
         6EU9WCateJzk+ahLjHMeilSg+darwp+IWuIeAtPxPUyRTf3jXj92n7y3iq6dfDcBEhVN
         lKiUHfljY6ZWBxmBZebE+4mIfNQpc+KKffAOIFW7HR0MMB9dHpUxmLclbehTRrfuzlvd
         EQiQL7umCDH3gT92Lugpm7twoOsru+eZstVkplaDyAjEF8a5kOE+WUrf2NXoRsC1390b
         W2iKm8on10Px+b86J7Z0s8w+TRcYHP30UQDdMyufOqS4e8BDp9/KWdvh+yby2ur7krnG
         Rqiw==
X-Forwarded-Encrypted: i=1; AL+hErEEo5TJDjAbHG8pRPXwGqJOZMg7MW9wCk7Rs7MTG3cIWSFboDZKPYXBetONVmhC1NKYLqQi/gCd2A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9m7iN+q73NorCHbZYEEPH9Qpkg5dBbZfS7wA0RSodORv+lzwcn
	pBUSnXrA69VSGcrTk/JPSwObMIs18xMJmkhRzKXijP2KEpY4RCCnq0PVLHbW4RtnQeB3j7Mir7H
	XoR1WuKJ0/u6O6crLZnSOrTWDUzWNdws=
X-Gm-Gg: AZFdTZdkyti6zzibinaUAAf9MMUPy/JSc87Q+aLBSqhqT7w5jvGqllvW7C5w+HK8zFY
	sMk96FaKqBfEpyzQzp/cES/fpclzrWdnysxxskmxW68o19HFr/AgqfzzQFf5gkOpVNBYHBHs6pN
	EFLMpn1qJVQRCk5HHn2Ng2JNvFYP8TW7QBdP6WPDH1nK/56NE9iK+mPuvZ1+c4E0moQLbUX1iYC
	y2sfamLTRHxkXBRv5QFnu6+llIVD71ZijH6L+GPqWOX73VnDZvdKfJji/GRROm/yXzxFUouv00C
	WhOGbkaTrpgzL5wRiNHcafRRjCeXxIpaQH79QWULX+Cz72K6voehNZSQs30RpZH03zIZgba4jyV
	QntayR7vMKfDtYo4CkAcvTDWcsFHn3ZiB0yWmeKUfbZH3qi0gY+0Grjvg5pBsoLm1KtXK
X-Received: by 2002:a05:620a:1a16:b0:94a:934:6e8a with SMTP id
 af79cd13be357-94a09347012mr2576918985a.32.1795962329601; Sun, 29 Nov 2026
 06:25:29 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126201959.28743-1-prachodaysutar7@gmail.com> <314807f4-dedf-496a-b4e0-d034ac97ade3@ti.com>
In-Reply-To: <314807f4-dedf-496a-b4e0-d034ac97ade3@ti.com>
From: Prachoday Sutar <prachodaysutar7@gmail.com>
Date: Sun, 29 Nov 2026 19:55:18 +0530
X-Gm-Features: Aa3M54pHeqQUbWfVf8l2ID9PhuvjiTUP82RYOdmXkDg5OFuXJcFtfSxAM7fQz9M
Message-ID: <CAPE1b8XVOmBtyocoyXAnLQZY62xunSJEFvVtj=2SJsauG+jhEw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Add TI BQ27Z558 fuel gauge support
To: Andrew Davis <afd@ti.com>
Cc: sre@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	pali@kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

Thanks for the review.

On Fri, Nov 27, 2026, Andrew Davis wrote:
> I thought you said you tested this with the fallback? And Sashiko
> says fallback will cause a NULL dereference, one of these must not
> be true then..

You're right, the test note was wrong, sorry about that. The testing
was done on a vendor 4.9 kernel with a local backport of BQ27Z561
support, and the board DT used only "ti,bq27z558", not the fallback.
In that tree "bq27z558" was in both the I2C ID table and the OF match
table, so the I2C ID lookup succeeded and the fallback-only path that
Sashiko flagged was never exercised. So that test only shows that the
BQ27Z558 works with the BQ27Z561 register map and status bits; it did
not run the mainline driver. I'll describe the testing accurately in
v3.

> First, the `bq27xxx_battery_i2c_of_match_table` and the
> `bq27xxx_i2c_id_table` are out of sync, so we match with OF
> compatible, but use the I2C ID table to get the mach data.
> The OF match data is currently empty, that needs updated.

Agreed. In v3 I'll add the chip type as .data to every entry in the
OF match table, so the two tables no longer need to be kept in sync
by hand.

> Second, `i2c_client_get_device_id()` is only used as we need to
> fetch the name, but we only use the name in `request_threaded_irq()`,
> and we could use `client->name` instead. Then for getting the match
> data use `i2c_get_match_data()`.

Will do. For all existing compatibles client->name is the same as the
matched I2C ID name, so the battery names seen by userspace don't
change.

> Third, I'd just skip the fallback stuff. If you have to modify the
> driver anyway, just add a normal compatible and use it in your DT.

OK, I'll drop the fallback and add "ti,bq27z558" as a plain
compatible, which also matches how it was set up in the tree I tested.
One question first: once the OF match data is in place, the fallback
would work without any BQ27Z558-specific driver change. If the DT
binding maintainers would prefer to keep the fallback for that reason,
I'm happy to do that instead. Otherwise I'll go with the plain
compatible.

Planned v3:
  1/3 dt-bindings: power: supply: bq27xxx: Add BQ27Z558
  2/3 power: supply: bq27xxx: Use i2c_get_match_data()
  3/3 power: supply: bq27xxx: Add BQ27Z558 support

Thanks,
Prachoday
