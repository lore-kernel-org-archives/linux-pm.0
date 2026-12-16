Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386594;
	b=5FUfV97ox53LMyvjx+a31RPBB8e3Najse4x4o4ep82kfoJf1xO2296qhe7x9Do3Y81Cj
	 rVJiOUE7Dm6ma1v5W9nWHr4lIgo9RQdSUJPK5Sba8qKnsN4GQSbFUxa6B/d8T3LSw159X
	 jbOyq1EYXsbGeVaJoeLXqUekGPQJrHOIAUc8K4ujYZ1Qp4HoJdj5TVzmVefkr7tTbYADC
	 a2NPUP4rovDULkQfx/VCMeF3ojOoz3Shy34EfNwW+EGHikTauMT0/S/ZCC9yC+cOWIlDl
	 beTvb2YFIDmqzGIpLb2nyTZw4C4tWfbqEXH/gmS1Lc6yxHqfzQr6G5UiukLniGk0N3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386594;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e6yvHAXRcnzzoEYOKBKeQeVUdr/FkzRtmgqv6QgLxsA=;
	b=LIXbbbNFYSnZAbS7DAtH31jtH7tJYnFZQm9hXWr5WaVRoqQaxLnoWKf1ZN7sBR9MZa8z
	 HRtmr4uIGIKtWlIPk+lkA2d/v06d3c1YLWCiTvEJT5Lmbci1UFtoEfP1/al+tgew5TERT
	 3WzAqBMLTZvpUkF3Bkl6GSxi7nwG+n685dUVUofHoXORA4WCXj9mOed+2tD2HVjTmhm0C
	 n4KMt2V+b1ginFB6ZZeqfgIr6qRW1t+Ddraa96buqKfzeYtJ1NR8TnoNEgeZAikv4074U
	 DQ7YqGtc3oTYfAwm2YbgNoVEWBxvbQJPXtkzQFEJ8IB/aBSoCE5/9MhoibEGSYHWd7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doU762PS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB02606A31D;
	Wed, 16 Dec 2026 02:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doU762PS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDD01F00936;
	Wed, 16 Dec 2026 02:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386594;
	bh=e6yvHAXRcnzzoEYOKBKeQeVUdr/FkzRtmgqv6QgLxsA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=doU762PSDpJ1RPrsznSq01goh0i9vYYT+DhDtJP2qMFDMx7+HL7kwk4d2/YtVqAT3
	 0mUU0pQdo3mKHBeowmsGHf3aaNDsfYMr6UAZfeEyPaZP8fIm4w2+O8iU7E77m/Wc8n
	 w+vE/bgSEx5T5+DRun1dMmfy4npwU9h2za13f4iinSwhX+IwsD302oWO0TB1xD4dC1
	 NxsvPAeFh32EUCX48fxzj2ftfLa64Z/egjYeqLp4uqi+ObuUaQ399IMXYh3Tx8dRgH
	 5zn6oY8etr+va872OqB1apVd7rjDJDPB9RxQ0raLC8CFO4yFh0e7w4WpRxBVVplwSE
	 8LhuB0zc1/ExA==
Received: by venus (Postfix, from userid 1000)
	id 98748DBA30F; Wed, 16 Dec 2026 03:03:11 +0100 (CET)
Date: Wed, 16 Dec 2026 03:03:11 +0100
From: Sebastian Reichel <sre@kernel.org>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org, 
	Faruque Ansari <faruque.ansari@oss.qualcomm.com>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, Guenter Roeck <groeck@chromium.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	chrome-platform@lists.linux.dev, avaneesh.dwivedi@oss.qualcomm.com, 
	Umang Chheda <umang.chheda@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>, 
	Francesco Valla <francesco@valla.it>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
Message-ID: <ayHt_maLIjz7onaH@saturn>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
 <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="p7cu62vyxig6r57q"
Content-Disposition: inline
In-Reply-To: <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>


--p7cu62vyxig6r57q
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
MIME-Version: 1.0

Hi,

On Tue, Dec 15, 2026 at 04:31:18PM +0000, Bradley Morgan wrote:
> On 15 December 2026 15:55:31 GMT, Daniel Lezcano
> <daniel.lezcano@oss.qualcomm.com> wrote:
> >
> >
> >Le 15/12/2026 =C3=A0 16:24, Ulf Hansson a =C3=A9crit=C2=A0:
> >> On Mon, Dec 14, 2026 at 10:10=E2=80=AFAM Oleksij Rempel
> ><o.rempel@pengutronix.de> wrote:
> >>>=20
> >>> Hi Greg, Andrew,
> >>>=20
> >>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
> >>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
> >>>> <faruque.ansari@oss.qualcomm.com> wrote:
> >>>>> Hi everyone,
> >>>>>=20
> >>>>> I believe I took into account all the comments and got the different
> >>>>> reviewed-by tags from the different maintainers for the changes
> >touching
> >>>>> the files out of the scope of the 'reset' area. Is it possible to
> >consider
> >>>>> this series for merging ?
> >>>>=20
> >>>> This series looks sane enough to me. I recommend this for merging to=
o.
> >>>>=20
> >>>> Let's give akpm a try because he does loads of merging.
> >>>=20
> >>> could you please merge the PSCRR series through your tree? I wrote it
> >>> originally and asked Faruque to take it over, so neither of us has a
> >>> tree for it.
> >>>=20
> >>> The series spans several trees, which is why it has not landed in one.
> >>=20
> >> I was expecting this to be routed via Sebastian's tree, any reasons
> >> for not doing that?
> >
> >The series is posted since Oct 19th, Sebastian is unresponsive to the
> >different pings from Nov 2nd and Nov 5th. He must be very busy.
> >
> >Bradley suggested to ask Andrew to pick the series as the changes touch
> >different subsystems.
>=20
> yeah, but he's seemingly busy too.. hmm..

Sorry, in AI times I receive patches faster than I can review. This
series has unresponded Sashiko feedback, which looks correct to me:

https://sashiko.dev/#/patchset/20261019-pscrr-framework-v17-0-69ea6cdf4731%=
40oss.qualcomm.com?part=3D6

Considering how much core code is touched, I don't think this series
is stuff to be merged after rc7 before everyone leaves to holiday.

Assuming the Sashiko bug report needs a new revision anyways, please
update the timestamps in the ABI Documentation (and possibly the
copyrights) to Jan 2027 and I will handle it in January after rc1
is tagged.

(FWIW if somebody else wants to merge this I surely don't mind, but
I guess everyone is quite busy...)

Greetings,

-- Sebastian

--p7cu62vyxig6r57q
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsh8VQACgkQ2O7X88g7
+ppsrw/9HuJdfaf08rn9o3NYwwjt2P/HnEnzGBIemx5Pw7gXBXLxV2+vqDRyrJBD
F04BKVfwN80EL4U0T0iSh0s4Q/oKR/B3MX/rwCmCVCSga3jgzg6dQUYaLNA8VY9D
FvzD1JNzLRLZAmJoUD3LeLAF/zmjykvog2WeqOAelyJDlWQEeokPbqb1i6mhXG6q
v5eb4a/jkLFhQdT/jP5VGrkOuAWqISv4q63I40UIo2lvxrZmjQDHMNRS7AeI1MEX
WsNNUR3YZY8+2RC8P/1lO4u/UBpDra8Ezhu+lVSLVEnIxBwmTWcaA5+3yxJ8Fxq9
lBYYppUVyiyBTEEyNVnq1t+fFMGICK2KRDCw5+BrXGb9Bx/+kPdUIkWqGBSz1Ihh
a/nXcNTqNCRRrujQ67mYG86uYBd7BYl8axXl16D+pLWEctCBSNgKrLmaPAsOvmBV
5FNXdFgPT+JPwdnlriDsMqa4VDGUuL2sS0BtAz0q5jlj96SQ+d9ub8xeEHYOkFPG
J46Y2Cex6xPtfvaNuqyK9cVBDzLcMaaAw++c2DYg0Pb8GuLbw5fpIYL3oF2i4Plh
N2FJJsXfsvg76eS+a3z/WLl6GkWpzXOVdmvtFC1iPl3SehWDrMfGdtXecL0VFDPU
oSlvNBsXllmwdQt46pV/+eE33x4dMV8/LYZKXkv2SPT0Ta62Kpg=
=LLNN
-----END PGP SIGNATURE-----

--p7cu62vyxig6r57q--
