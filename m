Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121303;
	b=ax87LVRmL6EfKRjHx3YWpyjj0TFG/QHlV/emDlfvhPJAehjRz56O0agCizolU+T3iqub
	 rYCeZc/7aiz60sxbmJ+lIfhfSrqOkphEHeFGvHEluLunkrt0pdsUKngV/Wh0qtuOmPM4N
	 +RGVvfk30yFyoxMnCwI8mOowXGt5Gl0sR+6NId7btq2GIE0rI2CLC1NqtvkEw/hWPioqS
	 fKJ3lIvvgsunGOCJERLC+zXMPMLSXZXfWb473L0/g+ELrXx65BF19ufKsNlAGOLGRh+E7
	 QobxDpb3mRdFWQggtR3cxPWScE98gr+5/Ueq0OXsznuBaISa7bEPdrdA+9ZdpU1S5SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121303;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=bNzINvoJGFiLifHuvNIWsVM86BgB31dtOCctyM3fVwQ=;
	b=y65iAVf6i0DRvawAC7LeM5+vhCoCED7SoqF1fa9MlvbvxV4k83OcH+IGLsYY4sVRZ6no
	 J3pLvEVkdBJUg5v6ED0aIw7aCkthBkg4JM0XBjQE8NZ6gwLokEhoLU6wgo3zjq8m/4+3r
	 DpG14J3hjc5rhpFPRPpULGh6yqfODiDWESnzKnaQ0HSNh3ljx41sM8AUvxF+DZLPaBOUv
	 goozIacTZX8uwgEwSRS27nWw+bivJK+Dk+3ToFiDjWuuS/WSkJ3bHDIoNT37HwQbsYCk6
	 HgLugqOtbckfpM7sQ2Bfok+Yd2+Hsmq+7FLuBsTxM630PikEGl94XhltBQnzykKFTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LiSpyA/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906CF606A31A;
	Sun, 13 Dec 2026 00:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiSpyA/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AEE61F00936;
	Sun, 13 Dec 2026 00:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121303;
	bh=bNzINvoJGFiLifHuvNIWsVM86BgB31dtOCctyM3fVwQ=;
	h=Date:From:To:Cc:Subject;
	b=LiSpyA/bWQe2ieqTExSkWWhwiLJFJE23Z70dKAKmIVbOGKQpMGBC1EzQ8/u8iTzRT
	 4BiFf1eZXowi3vUuVA3IIj4mkASZYJvxxkbi3UQC+0MhorBYJEECUZJRqvlq7D+v+3
	 3EwNq+GR6qOnhrDvum1GoufpuElJvF2SULJvzA1Bb2OvUssi88KB/crgeSTWFelDLY
	 9+uUEQora0B0hPeHLwERHIM+kt3hEdnHr1KsM2bh5xu2jv7sHyzHKuX7gXZUfRxV9J
	 KUQNbR6uFdV0EL80dqQHpfs+JVp5qCYQD4enE21AyEmpoklXX3erDSmmwR4UNPN8+v
	 38gTkeuo84kKw==
Received: by venus (Postfix, from userid 1000)
	id DE731DBA30A; Sat, 12 Dec 2026 20:52:06 +0100 (CET)
Date: Sat, 12 Dec 2026 20:52:06 +0100
From: Sebastian Reichel <sre@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [GIT PULL] power-supply fixes for 7.4
Message-ID: <ax2lvDmmU2urQyIV@saturn>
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
	protocol="application/pgp-signature"; boundary="rgxgjvj6lahral6e"
Content-Disposition: inline


--rgxgjvj6lahral6e
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [GIT PULL] power-supply fixes for 7.4
MIME-Version: 1.0

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply.gi=
t tags/for-v7.4-rc

for you to fetch changes up to ae66bd41b86fd8f69950054d5de8c721550161da:

  power: supply: core: fix use-after-free of supplier names (2026-12-05 19:=
11:00 +0100)

----------------------------------------------------------------
Power Supply Fixes for 7.4 cycle

* power-supply core:
 - Register per-device lockdep class
 - Fix use-after-free of supplier names
* power-supply drivers:
 - MAX77759: Initialize stack variables
 - MT6360: Fix input voltage register
 - Fix multiple ABI Documentation issues

----------------------------------------------------------------
Andr=E9 Draszik (1):
      power: supply: core: fix use-after-free of supplier names

Christian Loehle (1):
      power: supply: max77759: initialize registration, configurations

Rui Cao (1):
      power: supply: mt6360_charger: Set the input voltage limit in CHG_CTR=
L6

Ryan Brue (1):
      power: supply: core: give each supply's epc_sem its own lockdep class

Waqar Hameed (7):
      docs: ABI: power: rt9471: Fix invalid inline emphasis
      docs: ABI: power: rt9471: Add newline for paragraphs
      docs: ABI: power: rt9471: Fix mismatched quote
      docs: ABI: power: rt9467: Fix invalid inline emphasis
      docs: ABI: power: rt9467: Add newline for paragraphs
      docs: ABI: power: rt9467: Fix mismatched quote
      docs: ABI: power: rt9756: Fix invalid inline emphasis

 Documentation/ABI/testing/sysfs-class-power-rt9467 |  8 +++++---
 Documentation/ABI/testing/sysfs-class-power-rt9471 | 12 ++++++++----
 Documentation/ABI/testing/sysfs-class-power-rt9756 |  4 ++--
 drivers/power/supply/max77759_charger.c            |  4 ++--
 drivers/power/supply/mt6360_charger.c              |  2 +-
 drivers/power/supply/power_supply_core.c           | 16 ++++++++++++----
 include/linux/power_supply.h                       |  5 ++++-
 7 files changed, 34 insertions(+), 17 deletions(-)

--rgxgjvj6lahral6e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsdpeYACgkQ2O7X88g7
+poJ7A/+IXwdlbcUd6uT0bAFc9bHKdlfpmnWaPKQz8SJ4d7HwzLvLyfI31rzlZ8w
6hXmwj3wwS0m7vu4UYuAX7CEA2RQVL5B0FDixX0FOadUdhrTLFdRjk277ngkX4Xy
WjTgMywvEzbTAmaITejyQde+i4rFYeUx7WwzmdMJg0CRfiH0Ykp0snmcGeYSGFrr
Es1Z7gawghs+XMjy8C32LJ2BQSmiUi279Z8Rm+g44T5TNiJC+NuSemyTyqIVeX1t
sEJfHJRqiHHKP86Ya50hB+yHhIF+7OIJcbPiar+IeOxtmQ8A70uMTHvZ06SLax8F
tSNbYnONV6xN7OC8mnl6G1WIC1DMlCAqx6DMduX8dfhTWj1ZnMsdEvAEOwQp/h6M
YoVA2nUgjKUWEyMw2TH36VOQo/9AyJaz66OlhIUK2ccWpW7CTerwLFEZpAQP7+Uu
6XDbmqgaQnLaZprOCLgOTk+HvEdz/bvs4o+Kddd/B+amvYDUmEdvQOqBgctjfA3A
Z9tc2xWfqPRJSa1pquMhJg3u//FfhbG9KJqluc2YFC/eM/+8GYDxkEHTTYfRrwff
+hHqrOTzf06wesEp+hBxK/MDWg6f7sA7BB3OVYJwgY7iijAkBchSgShfeE66gKcr
b8Cluv90ls4Q8s3U+WRVtlkrzvUEJM5aeRv+0OhXNueU+EDfVHc=
=6NaO
-----END PGP SIGNATURE-----

--rgxgjvj6lahral6e--
