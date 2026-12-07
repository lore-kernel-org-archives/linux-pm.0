Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686524;
	b=R1Kj5ND+XSylhhduVl90wp6dZTVwLiOIKSSyuADAo5CDv6MeQt3QYaWJV956qA2sPE0v
	 9nuWPXVIAwRfJy1qu1kBReLCxxlFCnUFoTu2XryNWWDezdFh0BplilLgn1gr2qKyJLBX9
	 dDM0U3UzljAP0tCCbIQdmBkn7gbPDbWvJTFIGz3R/ixJT/8tI4VK5WU3OuvTOr+/b9qgg
	 VsKS0FwUnLf88tQJalUaHA1ulem2HIJpfkSi1QGvMEz7VqskOWFCc4cRcpqli5Ws0uz6S
	 amjCdCFwCdeiJ9z5WAPOtua/u8EUTzqOFg19ykiw+jfHNZACC4E4VGbS/h6B+JKPgSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ugrRA/goLNPzsWB5g7/pN/eyoCdH7Hns9oWRibSaBcI=;
	b=rcu3i6p3PQwLy/Uz1Qgs05pFXfwdKB3emTBX9HSzPtKO7wV1iamGPAO0FziHWsuN+fs6
	 Sh70e9NbXtEt1DFqAHnDVP4IWfgbozB/FnuhnJQodxoKkydFSeI7svNAdluy9vFRRfttD
	 KZV5zOvpQIeNqUmJjDMXcEx+vBaRuQ3ehRULtobYh5sCXxKZJEZBYQFXmX2QU+JkSb2Qy
	 GTvV+ZommR5efsss7FLRmDs0aNDmLY7oOpjRIUbIpTduvKWcvzvCrZS8Ib2tN1yy0Bv+t
	 9AIlQBVxwO/G7IQ4jrxCT18tmhq1oko0A5DrJBnjORy2qIPqAUYP8LGAcvPAkMcKQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bao+9Sct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6734606A32D;
	Mon,  7 Dec 2026 23:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bao+9Sct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819761F00936;
	Mon,  7 Dec 2026 23:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686524;
	bh=ugrRA/goLNPzsWB5g7/pN/eyoCdH7Hns9oWRibSaBcI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bao+9SctnSZuRju2DloqbykEaFi5z0G1fbPboek87ttOb3HKlYeOjNh58Ebv2X6Ea
	 BifeqCFfzizey03zexgjdNj0QlIFJeRIPrXFQwk0dxhw3fAtxHFYZK8Bs1ozTpMGEo
	 GfISAN6HOy8V2Z/NSIDHs2Lr4BUlJsAjoarmZkWqG+ZJCSjV+C1AhRKLSpBWmwSjr9
	 dNlZpA6kka1MyiGC8SKsdQ6Au5ZK1g25AQum6yWuAf1jDfkTJjFR5c1pM6tkL1ryGp
	 Ilt2urefi+dwomcmAX75R+KXM6ISmm5CXA4TKKnao6na67QJeb88NuQF6knuYLsRV9
	 fpUCCLx0k9XRQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Samuel Wu <wusamuel@google.com>
Cc: John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>,
 Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org,
 rafael@kernel.org, kernel-team@android.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] alarmtimer: Reject suspend earlier when alarm is
 imminent
In-Reply-To: <CAG2Kctrb0jgLONPzxjFtpE0O-dBtLTxh88oj8HXhLFC6gMeKqQ@mail.gmail.com>
References: <20261201061304.2825419-6-wusamuel@google.com>
 <87ik16kzg0.ffs@fw13>
 <CAG2Kctrb0jgLONPzxjFtpE0O-dBtLTxh88oj8HXhLFC6gMeKqQ@mail.gmail.com>
Date: Tue, 08 Dec 2026 00:35:21 +0100
Message-ID: <87a4mgk6km.ffs@fw13>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07 2026 at 12:10, Samuel Wu wrote:
> On Sun, Dec 6, 2026 at 10:59=E2=80=AFAM Thomas Gleixner <tglx@kernel.org>=
 wrote:
>> On Mon, Nov 30 2026 at 22:13, Samuel Wu wrote:
>> >   alarmtimer: Bound wakeup source timeout on suspend abort
>> >   alarmtimer: Extract alarmtimer_get_next_delta() helper
>> >   alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
>> >   alarmtimer: Hold wakeup source on resume for imminent alarms
>>
>> I've applied the lot on top of other changes which fiddle in the same
>> area. So I had to adapt them. Can you please double check whether I got
>> that right?
>
> Thanks for rebasing and applying the patchset Thomas!
>
> tip/timers/core mostly looks good to me, except for how
> freezer_expires is cleared in commit 182ec6e98482 ("alarmtimer: Reject
> imminent-alarm suspend in PM_SUSPEND_PREPARE").
>
> The clear moved from alarmtimer_get_next_delta() to
> alarmtimer_pm_notify().

On purpose. Because otherwise your resume mechanism which evaluates the
next delta would miss the freezer expiries, unless I'm missing
something. If so, we can happily keep it in next_delta().

> However, I see that alarmtimer_suspend() can also run after
> PM_HIBERNATION_PREPARE when using the "hybrid" HIBERNATION_SUSPEND
> option. So alarmtimer_suspend() can see a stale freezer_expire from
> the prior suspend/hibernate cycle.

What a mess.

> Some idea like this in alarmtimer_pm_notify() should do:
>
> if (mode =3D=3D PM_SUSPEND_PREPARE || mode =3D=3D PM_HIBERNATION_PREPARE)=
 {

I don't think that works because HIBERNATION_PREPARE runs early before
hibernation freeze and then suspend_devices_and_enter() comes way after
the freeze and therefore does not provide a valid=20

But I'm way too tired to make sense of any of this convoluted maze.

Thanks,

        tglx
