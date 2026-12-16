Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424186;
	b=Nx1FkRTFr+6csGXaqjDTgsr6R4znM9UpRpwtCFd6cc6T31dB3rWicDG1SbEqXSdyC2bZ
	 WjLeclb/Wf5vq9BVwCxWEtDOSZae4Ce0tCAfyzTNzLvzanXEJl6zGDENh9zbimsIH7Obr
	 JLFVw99XXJ3J/tiUNZn35LV/kb6peiXGJO4bNBf4XkLcHI0PPaMiNoK5MATu1jhVN7HYj
	 81n3Z34Em02U77hSM/P6UGTfNcUgHyhPTH/0JYEtIWRQph1RUv37D5eYQpNg0uUYX5OQm
	 9YA7Gz4YDAFCafxXp8DqAevbpmkTaeannxlkPyPusQSshEKs8CvSUaMIIRUcj415Wfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424186;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MIME-Autoconverted;
	bh=exLgJLEduDFqGjVusC65ZCOvycjsSKCNm87w0kSUjLs=;
	b=ErZJAar4tkkBvv/vjE+raBPKAthKQjXNa3LsNeSar5oWhdW1FVigRAs94SBJ6LaMjdjf
	 XL1JG2iu090LTZDu0jXGiofzgTQmXjtSc1mjbzPmkuTrZbn5kOZdx4lD7B+ucnmX+vx73
	 PKhF86aZUix2E1PBnILUVBwNFDhFVjV2wb5+VhFNUqtsl6cranKHbjfkEnW00Vz42Pf42
	 VMPwlp5QaO5xXuBzzrRZn7IiXPw3eUpiMPHF/Bjit9Rpy+5MTmWTcPpIKjBePHHEFHix7
	 EvuffwUA54eJF8jkN3jbd8ij0nDSEzOgGl9qoXjbj43lszu2dpRHHA/6Iixi00f9anQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tjozwik.eu;
	spf=pass smtp.mailfrom=tjozwik.eu;
	dkim=pass header.d=tjozwik.eu header.i=@tjozwik.eu header.a=rsa-sha256 header.s=purelymail2 header.b=e1eaaYBs;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b="Vz/T3I64";
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCE5606A320
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCE5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tjozwik.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tjozwik.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tjozwik.eu header.i=@tjozwik.eu header.a=rsa-sha256 header.s=purelymail2 header.b=e1eaaYBs;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=Vz/T3I64
DKIM-Signature: a=rsa-sha256; b=e1eaaYBsdNPxGTHJ5K76WnkVuktv0ygbc+NJo0Pk2rCLb8QNiXNW6nNvUr1EUbIwSuRVhsR1BBBFAp6nXcbiojO6SwGFzrecPttF8muevnWqbgOU7hWUnJSEaT+ya5QAXF9DMqQE9N9lqkg2k4t8bHEw8LWob03Q4UNY31V/c/83VMk/nVeHkJDI53UTRW1MF58s93mT1QxM9X8NkVgkdoYLQBvg8H+O8+2fQa7KohLctuXS8BrKf4Fx5lixFI04PmLwAOaYkkYteXR+efRE3Z7xCZ3tS8mg97IFEQ0B4TXzrT7NdvJp19kg8jNGgpFf6esW/Zp0s726WcITOYFhWw==; s=purelymail2; d=tjozwik.eu; v=1; bh=exLgJLEduDFqGjVusC65ZCOvycjsSKCNm87w0kSUjLs=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=Vz/T3I64BzgH7TZvv8YsI8QamUJhoDtIW8Nd2Xhxi8rYJAKoXTUJDF8pY6QFPwmL6UQhU1/zVupmnfCcKyRrEj++jI0vR5EN1/lScCN91G6pJLZ3v10Ut5MGqIpltM+TU27xy/sEbO33A00mkeZvawsEqkXHl6HcQXmqKAgU0WWhngXrptZQaTtNxV6zbzA98YYlrkB5mJlU0UbMOFa3a4hxfz/881bvu7nC9M9vY1o1JeQQYHqEwtSVjhMjTi073xj0bSPOGHScJZ1O9+0if1aleG9OtF+tsgfQvHVFMWl5kXtRz9aHX8ownyxKFoZ1gXwvnXMAxShf+86XIgymmw==; s=purelymail2; d=purelymail.com; v=1; bh=exLgJLEduDFqGjVusC65ZCOvycjsSKCNm87w0kSUjLs=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1868138:1540:null:purelymail
X-Pm-Original-To: linux-pm@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1675913429;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 16 Dec 2026 12:29:01 +0000 (UTC)
From: =?UTF-8?q?Tomasz=20J=C3=B3=C5=BAwik?= <tj@tjozwik.eu>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: =?UTF-8?q?Tomasz=20J=C3=B3=C5=BAwik?= <tj@tjozwik.eu>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Daniel Gibson <daniel@gibson.sh>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] platform/x86/amd/pmc: Don't delay again after an aborted s2idle entry
Date: Wed, 16 Dec 2026 13:24:13 +0100
Message-ID: <20261216122734.70823-1-tj@tjozwik.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <02befa6b-0137-8027-615f-b40ebe33e13d@linux.intel.com>
References: <20261206230214.67295-1-tj@tjozwik.eu> <19158dbd-ad05-4d25-8b64-790f16654b16@leemhuis.info> <02befa6b-0137-8027-615f-b40ebe33e13d@linux.intel.com>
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
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

On Wed, 16 Dec 2026, Ilpo J=C3=A4rvinen wrote:
> On Wed, 16 Dec 2026, Thorsten Leemhuis wrote:
>> [...] it's best (or kinda required) to focus on mainline and next [...]

Thanks, Thorsten, noted. I should have said so in the notes: the patch
is against mainline, and before sending it I checked that the issue
wasn't fixed in v7.4-rc5, linux-next or the pdx86 for-next branch. I
tested on 7.3.7 only because that's where I hit it, after 0c2c928ea7d3
was backported to 7.3.4. I can also test on current mainline if that
helps.

Ilpo, understood. If Mario prefers a different approach, I'm happy to
rework the patch or to test an alternative fix. The EC on this laptop
sends an SCI about every 0.6s while awake, so it reproduces the problem
reliably.

Thanks,
Tomasz
