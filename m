Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048945;
	b=le16/mlx6MmaydxHytpweViu7VURJGiaiZOJjlxOI0kWW6IHfWD4osX/h7lKRloZNuL/
	 sU94kaLZQBgyQ8fRw3Q2XOgLnAYr1eOf1uYWeotefSMm9EellU1MRpSA8ldn4YilNrNAy
	 foAuo0+VSkGyRnX2TTofA4Shk+iDE+NFV9Xk3t8QaOI+/UFwbPktJfX8f6F674C/1m7or
	 7dFnizRzX8vrThv4c57TEsWQUQ0QIIhvFYlBaTixfl6zPQr18DXPE0CiF6V9igXhokReM
	 k3Hrf5U3oyFaWJzJbFc+UZfsqUkrx6uEuKbUEE/PzYZtkNgoT65QQ8LFaMDUDV151TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048945;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=GFihHSnDdQH1BwdErvYL3Ma/DvkNs9kXWthp1sPXi74=;
	b=NIBogVfnQAfqEst9fOruYDsVu9bAGNnlL7qhxx98PHinTuF2hFm5lSqyTLVyp7CDaFG9
	 5ptRr4Q9ADZQ/7tx4pLpBZMVrtO5NzBjKKr8DyZB9WTrsmm1X+TCC0ivLVZB+InZh+TnB
	 vOOX7Cx/yPXfpD3GOK+iCF0NPj4PTSmVCyR7M6bUhqrj0qO74f8leJU4oNG4Kot2sA2+Y
	 tQTzzLfU8CWtxcukHkmZsAJOUwiJoDqtNpriGDTvgkoa881iydCvuiVaA8jMUhpDJhYCf
	 AWdN4meicwIek9SjZY6Bgtt7Gl9A+SfxalekjqjNIOdE7tD6YRe1Ap9RHTzHPdOQhTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=YkPzI80q;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E1D606A31F;
	Wed, 23 Dec 2026 18:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=YkPzI80q
Received: from [141.14.220.44] (g44.guest.molgen.mpg.de [141.14.220.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 4CA464C034DD30;
	Wed, 23 Dec 2026 19:01:15 +0100 (CET)
Message-ID: <0713c277-0b80-4873-8149-dabde0cffb52@molgen.mpg.de>
Date: Wed, 23 Dec 2026 19:01:11 +0100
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
	t=1798048877; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=GFihHSnDdQH1BwdErvYL3Ma/DvkNs9kXWthp1sPXi74=; 
	b=YkPzI80q5ij8lCX1m53Ao0n1MYiSZN5av8qIYA+VdYczROn6IyX2h2h0D05aA1KJdfkwgJwo8Ow7
	ZZTNMhLgW/BN7fprh9t8qYvk8RFqC87ZFmAH/iKIxZZCHsSp0lEbYcUEmHmJB+2gDrfMQl5He6jlDy
	U+E5YkEhOxBIcUpQOaq3E8OJeILWr33ZnCfVl/lIezNXRD0tT6tVxEX7pA15YzZJ2KVx/P7WgJB1SJ
	rOBmDiyryoYHxBR8EgznLMxx1tVFupGDXngab6+3J4ZZ5lfDEKfryRtU1KmNaDAFsW8aWRFPwJHvrA
	FjkC/6UorrxkOSTE7PmDqumkcuCKhFcA==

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
