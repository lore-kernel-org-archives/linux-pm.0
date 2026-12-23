Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048912;
	b=vi3DNLqDEEksmqDf37Bpb6jlZ3ppGBfJOl7u1m0MbrSbGu/KlW3ocDBJ4Vb2o5hh8LfQ
	 niKIT1nXu0KTNv7VLHaf+J5SRefyQMh3lpwIJCjGU9EWOTcw58kMcJEmcGaMrsPP1kH9H
	 Ij0nx4n7RW6lWZmM5xBjRTD6lnjc/2wTljh4EMvyYy0MHDHO8Q5l6xDfEg39IKCEy8por
	 P/cCzEmyvDbN1bOgUV+8Aj56BwiBl7DTmbs/5QddSGlDWYMArdQX0QF9JCWCk0GHw3by8
	 DXExamm0zM+Del1LDgo/avUSeXpaM5q6dqKqeCvnDGIycOD/B2VAlf6KKBJUcP7tBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048912;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=GFihHSnDdQH1BwdErvYL3Ma/DvkNs9kXWthp1sPXi74=;
	b=BuHwoeuBQ0q6O8Xn9fXgV4R2TrPQNxb7bdLyn3Swrj/894d+Qr4NnyWd6uBK3+GD4R/R
	 64oRXeo/AYe2/ye4lAulAOmHFq/eYTXCN4x6yCX5iVvwSR+TxGgkmhOMxfCAecp8zUV/X
	 pdqFbtKUZEoNiUvf4sbzgUad/Z7vR86DJp1xzEYqP/Ef7jtMKcgBLgxswURGCma4TUJno
	 EDX95BUzfBCMEOcemYJmvKYNy6AU0+jTCUIvHXRwTgv0WVhVPhpTFdjquDLfbEX+iK858
	 uWO2Lh2hbzJFoT3TFNO1cJ3pSQSpZR0tyTXniWHgsA3QXGRTJvdh7fH+UKJpFEpudNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=beT2iVT0;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1216F606A31A;
	Wed, 23 Dec 2026 18:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1216F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=beT2iVT0
Received: from [141.14.220.44] (g44.guest.molgen.mpg.de [141.14.220.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 772114C034DE01;
	Wed, 23 Dec 2026 19:01:01 +0100 (CET)
Message-ID: <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
Date: Wed, 23 Dec 2026 19:00:58 +0100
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
Subject: Re: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during
 system suspend
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Mingxuan Guo
 <gmx472@qq.com>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Andrei Kuchynski <akuchynski@chromium.org>,
 Chia-Lin Kao <acelan.kao@canonical.com>, linux-pm@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1798025836.git.tvlad744@gmail.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <cover.1798025836.git.tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798048862; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=GFihHSnDdQH1BwdErvYL3Ma/DvkNs9kXWthp1sPXi74=; 
	b=beT2iVT0NpSn0i3BufzRR9++LW/3XxDVWR7D+gKSeMlyvxResi1a04bdVND/DAQd7QX+EgVoXp4L
	Btalfh5HYGqsziEVtImFz5l5SoelOWR2vzpD4ZgIUODA6p0bAfNezxp088KRM8GkiQrSP5PcULc1AY
	0v6x3Z0SGCdOd+GyF8q0UGkseAMVWfJI/8sld/4RjhA5tjqrAOc+8mhBmoDBHB8if4svnYucJdve3J
	PQIJldXUXC89XN1IMJ9Hcs00hnl+eSgvXCUgaSMvk9c3VB0qGRTOEx4epCEX6XrnqQpcxeiRULzSCe
	NSDgHcnSF5T8FZyvvYnmMvTXHDzMduKQ==

Dear Vladyslav,


Thank you for the series, and for fixing my commit 7c4a234bd31a.

Am 23.12.26 um 12:49 schrieb Vladyslav Tymoshchuk:

[…]

> ucsi_glink does not call ucsi_suspend(), so that part only ran from the
> debug hook and not on a system that uses ucsi_acpi.

I can add results for that part, although from QEMU and not from real 
hardware. I use a mock PPM driver with one connector, whose suspend and 
resume callbacks are wired like those of ucsi_acpi. The guest suspends 
with pm_test=devices, so the freezer and the device callbacks run for 
real. On next-20261221, without and with your series, three runs each:

                                                without   with
     connector work pending at ucsi_suspend()   FAIL      PASS
     connector change after ucsi_suspend()      FAIL      PASS
     partner task due while suspended           FAIL      PASS
     ucsi_unregister() during suspend           PASS      PASS
     ucsi_init() fails during suspend           PASS      PASS
     suspend while ucsi_init_work() retries     FAIL      FAIL

In the first case, EVENT_PENDING stays set without your series, and the 
hub plugged in after resume is never registered. In the next two, the 
PPM is accessed while suspended.

I had prepared the same change as your patch 2, but without your patch 
1. With only that, ucsi_unregister() is stuck, and if ucsi_init() fails 
after registering the ports, the suspend never returns. So patch 1 is 
really needed. With both, ucsi_unregister() takes 4 to 9 ms.

The mock has only one connector, so this says nothing about changes on 
several connectors at once.

The last case is also a regression from my commit and not a problem of 
your series: ucsi_suspend() cancels the init work, and ucsi_resume() 
does not queue it again, as ucsi->connector is still NULL. The ports are 
then missing until ucsi_acpi is reloaded. It also happens on a Dell XPS 
13 9310, but only with injected GET_CAPABILITY failures. This can be 
fixed separately and should not hold up your series.

The mock driver and the test scripts are at [1]. To repeat the tests:

     ./build.sh ~/src/linux next-20261221 <commit with your series>
     ./run.sh out/fix.tar.zst


Kind regards,

Paul


PS: An LLM (Claude Opus in Claude Code) wrote most of the mock and the 
scripts, ran the tests, and drafted this message.


[1]: https://github.com/paulmenzel/ucsi-mock-ppm-qemu
