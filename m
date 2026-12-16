Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464166;
	b=v658aaR7JFdjzpNT3HF8c31PQ281Y/HCaAtdSoq0gqDsJMCarXvI1TE5CQ8DZlQCM4IE
	 iK0vtUXHn8xPD/7X68bxACjREgA63h/LlGukQRsuX5hd6alm06aljDw02PKFGEuP1f7dR
	 f+wFvz97UK+wS+KxV38dWP7dm3nBSNXZKhD8Eu9X/uXwirTckQ5lHqIrCxfy14xkedhJH
	 PKNOogJq07fpitlNAw5ZW6qAcwI8SKjiEBzNSd6IUhB2NlfWtc7DfV1Sm2FoSlJv9rR7a
	 PC+G+mSovS+lfV50M7Rz6E+4uaDMu/NAwKVrW0xlL0peTapI0epEISOn4BZrhHRsNUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464166;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MIME-Autoconverted;
	bh=m5ZQUkYwFkmrJpxdXHOdMpyHV6mQDHUndeFpVXBlFiU=;
	b=2PvbbPFdpgp5p5X+qxJ1CV3xh9XN5bWGo2tDPZsg/XDJDkHfPLMnqelmMsjcf7Z37ZTi
	 g1eoIccPSSMGzZMHLPa753Ws4VFDjFXNMxtquXUyxGsmXBRO3Y4HcxHocBhLur1FW+pmi
	 Llu/2wJ2dHhJYUs5RbYc1r7qVXcFKc6MyqcQ3YEhbXjWhuiKFv9MNAuzvha3d9bvfC9yo
	 jEyf72Z1H+q44pWsZsJ6uLo/jDnNkIxLvUOgl9mis4Rvw2EWrVgbGyIFQXC7569J0d/Hk
	 nyBvJrztCvmXimPelldWk0EAna59zlFHORJcFlrUxi9HxojZqLkMi8Wc1oQv0aQ+zVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tjozwik.eu;
	spf=pass smtp.mailfrom=tjozwik.eu;
	dkim=pass header.d=tjozwik.eu header.i=@tjozwik.eu header.a=rsa-sha256 header.s=purelymail2 header.b=xfzt37oU;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=YEeq4q5I;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B10E606A31D
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 23:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B10E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tjozwik.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tjozwik.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tjozwik.eu header.i=@tjozwik.eu header.a=rsa-sha256 header.s=purelymail2 header.b=xfzt37oU;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=YEeq4q5I
DKIM-Signature: a=rsa-sha256; b=xfzt37oUznKpVjS9ONjJTubkFd2ePKdfQwZzMuUDDz67w2x1T6oCrJNXRTEDPfr5Ul36oGfZ7140SfSTCuaf//CDlgD345VAZjchyu7aoIR4LuY8UmgicKQS5sdV70Maxa7kXKgYDkx+l2NzIphyusykZbZ5SemRBCJuaiU9mchFnlRgYtiliR9/bkpKMnGNJqRRzy06d2Lkwo4SWBqGfNbFmEy89grzAWS40JmHYEajwd+f6/C6ymtSsK7ggbcME8FYzEq/VKkQeeMOPSrMB5a+1Jg7yyes7KE/hYDE9GYfAO1wVVfv28cJPfy5gT6tFa8LJ2VKkOAJLfvTT7DLdg==; s=purelymail2; d=tjozwik.eu; v=1; bh=m5ZQUkYwFkmrJpxdXHOdMpyHV6mQDHUndeFpVXBlFiU=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=YEeq4q5I7Eu7rwsX9Sz71A6XRmTqEvYvuDZ4z1D+xvXiFODam+wl5PLpS59a42n2VTUN4fWJydoFYrsKfO6Eo6DpnKIHPBJ2JS0BhEUpbo1WqKia47BU1l7Y4iP5TP8Zph1Cn3rNQaQIIyfUgwfucF0UfAw4X1E8wcDGktuLzXWfTDBj0Kxiz1LpfD02kmr5V6L0I7xod4dRS+xS1pKR6cxHIyaKPIPfOvCIwZJyS8nmOwjVb/QM7J9ScwvQgbxAxoBMqaV+EKpBZzAbECg3o6QdVuTtYOj213rzgZ2GPirP6pBhvA07GamFHAowxi3nHozR6kBf6pQ/HZrt4kHSdg==; s=purelymail2; d=purelymail.com; v=1; bh=m5ZQUkYwFkmrJpxdXHOdMpyHV6mQDHUndeFpVXBlFiU=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1868138:1540:null:purelymail
X-Pm-Original-To: linux-pm@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -787584612;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 16 Dec 2026 23:35:36 +0000 (UTC)
From: =?UTF-8?q?Tomasz=20J=C3=B3=C5=BAwik?= <tj@tjozwik.eu>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: =?UTF-8?q?Tomasz=20J=C3=B3=C5=BAwik?= <tj@tjozwik.eu>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Daniel Gibson <daniel@gibson.sh>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] platform/x86/amd/pmc: Don't delay again after an aborted s2idle entry
Date: Thu, 17 Dec 2026 00:33:10 +0100
Message-ID: <20261216233326.38919-1-tj@tjozwik.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1769e0b7-fda9-4d73-ba0a-a99131aa41ac@amd.com>
References: <20261206230214.67295-1-tj@tjozwik.eu> <19158dbd-ad05-4d25-8b64-790f16654b16@leemhuis.info> <02befa6b-0137-8027-615f-b40ebe33e13d@linux.intel.com> <3396a2d0-13a8-4405-bb0d-4e4ed1b29b5c@leemhuis.info> <1769e0b7-fda9-4d73-ba0a-a99131aa41ac@amd.com>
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

On Wed, 16 Dec 2026, Mario Limonciello wrote:
> IE why is the EC sending UCSI notifications every 0.6s? [...]

Thanks for looking at this. Here is what I know so far.

The SCIs come from EC query _QC5, which does Notify(\_SB.UBTC, 0x80).
CCI is 0x00000004, i.e. a connector change on connector 2, about every
0.59s. GET_CAPABILITY reports one connector, but the SSDT declares two
(\_SB.UBTC.CR01 and CR02), so ucsi_acpi logs "bogus connector number
in CCI: 2" and never handles or acknowledges the change. I tried
acknowledging it from the UCSI driver with ACK_CC_CI and the connector
change bit, but the PPM never completed the command (10s timeout).

It only happens with my USB-C hub attached (Genesys Logic hubs
05e3:0610 and 05e3:0625, ASIX AX88179B Ethernet 0b95:1790). The laptop
is never charged through it. From the journal, Nov 7 to Dec 13, with
the hub attached: the notifications started in all 40 boots that had
a suspend (in 38 of them only when resuming from a suspend), and in 2
of the 21 boots without one, and continued until reboot. Dec 14 to 16,
without the hub, on 7.3.8: not a single one in 8 suspends.

It does get into HW sleep with them: once it's in HW sleep, they don't
wake it up. With this patch on 7.3.7, three suspends spent 99.4% to
99.9% of the time in HW sleep, with 1 to 5 intermediate wakeups, all
right after entry. On 7.2.15 and 7.3.3, 10 completed suspends started
with the notifications already running, and none of them reported
"didn't reach deepest state". Since 0c2c928ea7d3, each intermediate
wakeup is followed by a 2.5s delay, the next SCI arrives during it,
and this repeats until the next real wakeup.

Thanks,
Tomasz
