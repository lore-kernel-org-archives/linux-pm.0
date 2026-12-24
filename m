Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076827;
	b=iz1akMEIhqd/x+CetfwBZ3oDGapY4teWSL8L4ir+Akz55BAn/LQESFIiV/zry4Ohs1ZE
	 BmIH/QPsZtBMomrv2WxygMWvJZdXp5212QjrdLf6GRmMq0q/7Htua1sw/+YIlCpb/Topx
	 5lkjKJx928HnoUzlzyeV36mj9mSRVgAF9g+qMjzB+hLj4DxH9X9TplzhJKlvQgzeghQAE
	 EfYnTyFjLNPcZIagmVe4QK/Uge0r7tNOOwkvidVUg3ZDxCQmOV60ynC+P2l5aq9UAelU4
	 3N8qZJhGEG73W3Fqppd383Yb2B75gjLu+lGCcVSJoeHF2bEFFwV0zFqWhmdr5TmISyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
	b=b6li8kluWa69xOHif0RJwN4Z4wUoG6h08ilDi+uVEkpveo4F9IBdrdElReFyxU67Y6oz
	 DyGyeanf9NhxTRbz2HMbg9wXQ0KW6z/UrO4z9GM8ESn1U66bZhvuBXo2p+/U/vsP220jm
	 qRWaXIP124sj0sWfbGBIPaQa1T+aH6SxIRb3ldN5OFIJI9EOwul3dFe9l9PbgGqnPNXb/
	 cQXuLdVVzfKmjELgGQPSltWa23eE9MYCqRI22ZmX1jxqz6Fv/m/autSHoGVxGKMGpDgkn
	 xaLSnK4jtJ56Q3m6mgbvBMyZdoXYw/ir5emuWsU59B8GQ3YasnITz06DKpQ4GXP1RfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNBd1uxi;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C69E606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 01:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C69E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNBd1uxi
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so22247635e9.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 17:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076825; x=1798681625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
        b=GNBd1uxijjmWfTRk+DKAhLPM7JBGnn4V1SU9i5iOQX5sokW7r/fwy6CNRr7vRA7yX3
         vEbVLFYJDnMRsTQWywe/c1qmw+Iv93O2WOvbdtI/IOhIzT8VqbNx8SIS/cnqvXGNjAd8
         oCp1zH9uxo1aXheJ523tSi/vALddNE9T20KODEp5CHkJwEvExNLSj46ONi9MbgtlkVV8
         oljDDkiO0iNUfFz9PCF9KK63FJqTQ25TgB9oOki7704X5nQc2ikhzURTTtSupFfMlTIh
         QyXsBozAGwqDXbMB5yQPCyKpaYlDCXZjTkOVBhWJYoBQF9YnHxk+yBQYe1BLzhTqaTo7
         bMKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076825; x=1798681625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
        b=T6m0kBvIIgAihJ0cSNqhpdDgopPkKexN0/Qq2faZuCcsa5D3LW5dn51DFnrAMPBGUN
         7KQlR4fPK5Wkp4M1oHY+eVfPQ/OWy76nco4/YrCihF5YhhW1TyaPivxHUKOAiDdE3k/I
         VelG5tP01TVnmdvLLyzReNCZM4D+CAA4UvhspvCFJ2iJcB46L/n1+9886PZrSTQVG+o1
         J+/vvaLGnTCRpbD2AdLnOgi/YzwRyHgJoX48tnzpUSzku0sJghiIeKuFlyyWk03oB48K
         3ClYwU/XM1IZk4/9Cb4MCqUY2Bqoad4tCM3EWs4wtm/a+ZE4qF1MrvxE+CSqFk9s7gPt
         Kh6w==
X-Forwarded-Encrypted: i=1; AL+hErFkUKfLbNwQcD2uGG6NZdcsK1ri2H98P+CFHX8RN9KB2QG5KaZ3a8CJBaL/sm+xqLasfwMCfdAdvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3hfSJ+WMtKi1RknY9HZ0e/l1+VbTfIdjutkh+7iXG15Nk2iQm
	4x09yJvf1H02gfqTui8Sw7+zMTUT8wowHBhuILEkbgfJZU3IHuFn2Dt/
X-Gm-Gg: AZFdTZeJc7bGOaWL7LAvqOLH9Ut5wsq2z5cRQWj9KS28lCu7wTsTWmoUicaZ44uEE3g
	VYQXLXhtqswFomfAVxVqH2obFg3pzmUrejoTgphVNsVzWRpyM8tFnjwB+OgLFt69aGf8MQNLAta
	0Ii6mtvzxqHWGBPqfSvHskFGsLlpZvnxHMy4SD+rlg8jkvxaeX/2C+ZUrOJUDgmUyM/v9WcJcfl
	Tv1dQbWMYjc2OMiQDhclexDUBO6BE8d6olE3hSvmocT8HNo0MId0aPkDRKvLTvgk/mG1+GRqnXM
	3yC/EJWW54mFNlohMt1i54JnpqUJj7ILdDDDz28hKyulSD4K8/5Z4e2CTjhCK25QqEPx3Gv8NFc
	AhkdTTr2zuh5r8tFBEh6fNFjmDaB8m8LgfAT84VpTXAStPJD6CFGqqEW+yLLIxTGxk2D/0x0cKi
	1jRTGowdnCt6Vwb9f6N6spKb9LKCD9/J/vLWy2wBctVA2xLoJlpMvtoTL1EKkj7axGNWl8NuXmW
	9AsE6rz0izTOnFzAdM4JwMWt+CvYeI0yv8/IRCbj8z9zmK+aVkjgoTnnDz3EQ0okY1+TrHaGnhX
	CUBRzn6mdYbGotqY7cNjFs12ANbcZoHVjy6//O8Qiuiq2cpNY27sf8wVmvQu4tDIN0N1qWQdqYH
	sHIwA5J1yMW4BrP7bFqU=
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr108936325e9.35.1798076825292;
        Wed, 23 Dec 2026 17:47:05 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm89217725e9.3.2026.12.23.17.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:47:04 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mingxuan Guo <gmx472@qq.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Thu, 24 Dec 2026 03:46:54 +0200
Message-ID: <20261224014654.14247-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
References: <cover.1798025836.git.tvlad744@gmail.com> <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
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

Hi Paul,

Thanks a lot for testing the series and sharing the QEMU mock setup. On
my tablet I could only run ucsi_suspend() from a debug hook, so it is
good to have confirmation that patch 1 is needed with a ucsi_acpi-like
suspend setup too.

I plan two small changes to patch 2 for v2 (after waiting a bit for any
other comments):

- Keep the cancel_work_sync(&ucsi->connector[i].work) loop in
  ucsi_suspend() and clear EVENT_PENDING when cancel_work_sync() returns
  true. That preserves your commit on kexec jump and /dev/snapshot
  restore (where workqueues are not frozen). It also avoids leaving a
  stale EVENT_PENDING across suspend while ucsi_resume_work() re-enables
  notifications before thaw. I reproduced that with a two-connector
  mock: a change on the second connector got dropped and was cleared by
  the first connector's ACK.

- Drop WQ_MEM_RECLAIM from con->wq (leaving only WQ_FREEZABLE) to avoid
  check_flush_dependency() warnings if partner work flushes a regular
  workqueue.

Your results are for v1, so could you run the tests again on v2? If they
pass, may I add your Tested-by?

I agree the canceled ucsi_init_work() case is best handled separately.
Do you want to send that fix?

Thanks,
Vladyslav
