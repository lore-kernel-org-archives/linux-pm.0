Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810353;
	b=GfxUXr6Cvl9JbgauypxFOMzzrkPEuub3w+kzpR+rj+4Pe6Gk9nuwTDPZ+IS8zL6PWMwY
	 kADTios3ME5OQ2h7il3uOFR/+vSw0Q/xenbeDmVXUpS+zPUjWZfPezCDXccUx/wDi6D/T
	 nL4SIUtatGzK3Qghys/14d+II8sp0TEck2iKt5xXUUxjdcJ/HUxt6iYd7Svo9j1V6w5sP
	 vwJ8B5qOXVin+ZMDA+WTPbzZ9IyBvRmfR27aB6JM3dSY8cYmjUANRb/1viHvmwPCKCrCr
	 358M/HmxipXfOtRiSBoD0CMsGt5iwOkoMqk3Z1qfUo5NMVhnJFEfNWBfQpbVzMEOD1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810353;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=ovheRZZrHZr7FWd2Diiu5t7ygN4aTHaj+76tFHJnIi0=;
	b=oCznEcUmJB9UwLMfqnRPtjNvh+tE4PpF4xwZZrOTUx0pbTZKlIhmF0rkZyTwU9I4vGLU
	 M93r/ic5kR/3yXdsmwe3xpJuCtXWgssBwC0PyCjENKjB0aqi38QQzLqC18Y2NN16jNyjz
	 +8kttnSQGBifdr5mp1sEjj9UZ5s/fvTeJP1yTCBVSE7HHlxpePrucsupcBxy+GYQ4rzjI
	 AeuX7KcGCl98NGstH8y+NTYxRx8A9FY7kjBSkzI1MzNKCNRy615JBZxr4/ULgHoRSdquj
	 Ck8tu9mn1eAuM6V1DpeNn+gkw2C3dttKqeFQ5qcumnVnl9Uuxdw+7snv8PIFr5CQTaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=OlFKQe2W;
	arc=none smtp.remote-ip=54.240.8.242
Received: from a8-242.smtp-out.amazonses.com (a8-242.smtp-out.amazonses.com [54.240.8.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0AD606A33C
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 09:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0AD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=OlFKQe2W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810352;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=ovheRZZrHZr7FWd2Diiu5t7ygN4aTHaj+76tFHJnIi0=;
	b=OlFKQe2WzK6ozQAcnE1Kb0cixeZd/CQT22DKkPs11Zn5dYsBcAF28PBuEL2K48rp
	mfENuxM+GmW7MJefmwsF6DTrKQn5D+23/0ZmXdXBhvUJOMnUP4+HmVriu3H8k90ktA8
	DKuCSXM///KRz9E4UAWUrQ/UvFgkU5ZXvEiCo4mU=
From: Customer Billing <support@mslogicmx.net>
To: linux-pm@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8D?=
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
Message-ID: <010001a25a3e2630-ed47ad61-c872-4692-ab7d-2dc799ff1fdc-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:59:12 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.242

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8D
