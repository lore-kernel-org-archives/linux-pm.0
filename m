Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893590;
	b=dJBUATTktyUsB3o328MowC6aIDg36MEpBCWNU+lmp7bqR6sZQqkw50GENiKDij64HoRm
	 7pM5giBgwe+9nHFPjb5wEcbkfWdTTcRcvAgZMDBYT0bNJTolcoVyXm9e6NfQcSxUxMfof
	 H4FT2+1QwfrsP3Y+BbKBozVMynsyrbHPPU5UHVS+PZDuoq6kJgKU7zic98FrFiFFZOJLw
	 8wNumpbjzPGTV8cJZYK8ZnoJt+78rh+LG4AvnMkvtxDaspPY4X6yxm/Z5CcSHoUTh69e6
	 TOkAict+slCCUAmhnqQKCluupi52BsXbdOSW3zuu0Ggfdn9fkVAWKRKDWCbOdbYSMBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893590;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=2wKTVvEI/AlgUKOBPRlAgoWlWmBhszaIm0KqPLyNePPdLqYsFUt1lDt+DHH2wHl5hdmm
	 EefbUzF2OfSx5CCTwgL+zqo4oqc2OFEgbLbSDNRPfnZ1uQ5eaJbDXRmNO8saMSWmDDzhZ
	 8kSxWELJRsSYFwxpj+WeCuZjY5F6w5BnwfPdKJlXzKM14KMkC+N310B7OScGViPgTZSEJ
	 dtcS+ZCXDBni6RJOi4v+t4AHMAVXiWDteabyz33y4VrU0tlhp7p/8S3FRwkBE2Ghr77xv
	 +jtBAyJWpMkxuKwF35hmCgc6uWzIcqkAQTKqfyWAeG+GQC4y84OjtcK0eyRhrzvKGEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=6CxXgkOG;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=fwHfLvuk;
	arc=none smtp.remote-ip=23.251.234.100
Received: from e234-100.smtp-out.ap-northeast-1.amazonses.com (e234-100.smtp-out.ap-northeast-1.amazonses.com [23.251.234.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88AC606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 09:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=6CxXgkOG;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=fwHfLvuk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893588;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=6CxXgkOGXlQJhRkQpEsGlOcl9MjujVjLeb4BtE2ZlFUD0cK9CuvzTiiXxEr4wr24
	tgNmgqZR8ygwLweuKpD7LcHJ4EwIkimXiLdSIwLD+lfkRB+p2+ydavJ6MeISC9nSceO
	yvkRGsE0P3sBh2SAZZZJmsvBudnxuBOaRZZ91LK/tsrKhSJMK70bNIwBSDpaMSPTeGH
	Gk/ZdRo+j9CZU6GQU40ST8AZdKefst4xxjizBMj8XmWx1ViQqtxmFpC4s9CRytH0N3P
	j/mA1XbLOSDHcx+p3mV31TkrlvPY18CqkPLn2K05LkmqGV4MTPSOHubiJM/8h4k2Ngs
	71X+G4zLrQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893588;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=fwHfLvuki7GUSceOdbgvS9GdL5lRi43UORSPtUaGTyU36X4332Z8FdtS5JG1HoQ8
	Uh8PlpiLc+lxDm+6r+8wKIwTa3kOEBWQUbA+lEofHrLzQXMVFBJuUaj0v4G+qn9w+Mz
	NZ/9GEAYde6IaNTmX2KVlmCefFs6UTxYam8dlhjQ=
From: Customer Care <care@chinamailservice.com>
To: linux-pm@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8B?=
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
Message-ID: <010601a25f343c8e-28bc7e49-3ce0-4172-81f8-05eb4dc812e8-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:06:28 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.100

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8C
