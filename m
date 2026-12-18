Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624329;
	b=qOWQreISDshTqsBmGyFMte6Le9rUYzZrwDXDeqz/9u58G8Ml9De+5qLHhBAJOrideHVR
	 AC6bSZRk3t+j85G45niL5DxP4S3ZOy1JST2z9Nd61K71IXumNJs0ilmC0sIPWWHawYiy8
	 ZoN5VdRfoujGsS6I+mvxk/raQSMrm+TdiBGVCiuCGrxS897NXzQ5SM8d3Dtu4GgjdBz29
	 vaep0nijgRmte6Bn38ItaHsIBJPz5j8WPWCTPkc+mPe3pH+J54225QqJy7sQuW1fXGxCd
	 PjIF4F9btwSva2b+EY+WwR+XTFXrYOy0t/V+Aed+mNSJvYBamyW1B0k2jQRy8CwpwgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624329;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=THONqnlXLhLzXne9HvATSZ8ALRlyfPhIPJn5b4MaR0o=;
	b=wclnyrVqfdvcpOzpB+/1jhBqnsYgjJX8PWo1lYZeZVEDltktQboN7CtmU7Ze44SriCjR
	 ydF3Y9qgSrrDCGSaIQAYTMgdfJ+0FMTQydRLW/1Bcxh9ZW8oMMMUfJkRPsN6R2rWfA5K3
	 dVHIYAHsdRf3DrweCho2onLgVMa4P0bCjwN8A2LfplV+84O1LYAReukZ772HruySPumA4
	 R1OzR7Mn86TOE7YJDmp9HdLv1gD/CK3LASUs0iz/YYqZ2Q+18/0qNya7zxoGMfKLTmFnP
	 w/rcUT/dgLRgXukNKFkPHpma61zNXxiITCXZQKmhdXgJmDvdEsPnXhTex4IsXYssWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE9NK6at;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EAF606A32D;
	Fri, 18 Dec 2026 20:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE9NK6at
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43ED21F000D9;
	Fri, 18 Dec 2026 20:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624328;
	bh=THONqnlXLhLzXne9HvATSZ8ALRlyfPhIPJn5b4MaR0o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QE9NK6atM8PHuhj2MFd1V74FnrndVN92iOYPVTLzPHk8lZpt1M7VZ6q3CD66h5kO9
	 +p+4tpGjatswC62P6u4q9k3THbImwyVw8Edcp/9d5opI3R0Gd/WcNbEpGw03iiISpC
	 xPoe8TPz4kgitGZIYgLz4jV4aJ2mfd+bZF9BCF0pe656Ygo+hhnTZCj9Ko2/rQ28V8
	 82vkaAyaHjeCaekAtDyK/MDZnE/jBO0bhmzzXySSaWyFbXIt+CFa4A74hPJXDK41Io
	 lmOxtB9KfwtjkZH5CSLXapk7BPETOIqkmJ9I0gFW5ujixOOFK8r2bqDESV48d8W35j
	 JjcI8S/pd4f9g==
Date: Fri, 18 Dec 2026 21:05:22 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Willy Tarreau <w@1wt.eu>, Security Officers <security@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] docs: security-bugs: ask for a fix up front for
 AI-found bugs
Message-ID: <ayWQ7XCQel9z5NpH@devuan>
References: <20261217135322.3660927-1-kees@kernel.org>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="tqmjqyktdvgzohr6"
Content-Disposition: inline
In-Reply-To: <20261217135322.3660927-1-kees@kernel.org>


--tqmjqyktdvgzohr6
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Willy Tarreau <w@1wt.eu>, Security Officers <security@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] docs: security-bugs: ask for a fix up front for
 AI-found bugs
Message-ID: <ayWQ7XCQel9z5NpH@devuan>
References: <20261217135322.3660927-1-kees@kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261217135322.3660927-1-kees@kernel.org>

Hi Kees, Jon,

> Date: 2026-12-18 09:33:07-0800
> From: Kees Cook <kees@kernel.org>
>
[...]
> I found the line-wrapping hard to read the diff, so here's a trimmed
> version of "git diff --word-diff":

You may want to try semantic newlines.  They are great at improving
diffs in documentation.  Jon, have you ever considered using them?  We
use them in the man-pages, and they're just great.  It makes the source
code a bit funny to read at first, but when after some time, it reads
just fine (IMO).

	$ MANWIDTH=3D64 man man-pages | awk '/Use semantic newlines/,/^$/'
	   Use semantic newlines
	     In  the  source  of a manual page, new sentences should be
	     started on new lines, long sentences should be split  into
	     lines at clause breaks (commas, semicolons, colons, and so
	     on),  and  long  clauses  should be split at phrase bound=E2=80=90
	     aries.  This convention, sometimes known as "semantic new=E2=80=90
	     lines", makes it easier to  see  the  effect  of  patches,
	     which  often operate at the level of individual sentences,
	     clauses, or phrases.


Have a lovely night!
Alex

>   If you [-resorted to-]{+used+} AI assistance to identify a bug, you
>   must treat it as public{+, and send a tested fix for it+}. While you
>   may have valid reasons to believe it is not{+ public+}, [...]
>   needless embargo. {+A tool able to find a bug is almost always able
>   to fix it (see "Send a Fix" below), and the fix is posted publicly
>   like any other fix (see "Sending a fix").+} This applies [...]
>=20
>   If you {+did not use AI to find the issue and+} are unsure whether
>   [-an issue-]{+it+} qualifies, err on the side of reporting privately:
>   [...] Reporting ordinary {+or AI-discovered+} bugs to the security
>   list, however, [...]
>=20
>   Responsible use of AI to find {+and fix+} bugs
>=20
>   [-Propose-]{+Send+} a Fix: [...] [-Please ask-]{+Ask+} your tool to
>   [-propose-]{+write+} a fix and test it before reporting the
>   problem{+: a fix is required, as the procedure in
>   Documentation/process/coding-assistants.rst describes+}. [...] the
>   issue is likely not a security bug{+, but still worth fixing+}.
>   [-In any case, if a fix is proposed, it-]{+The fix+} must adhere to
>   [...]
>=20
> Built with "make SPHINXDIRS=3Dprocess htmldocs" (Sphinx 9.1.0); the
> changed text adds no warnings.
>=20
> Reviewed-by: Willy Tarreau <w@1wt.eu>
> Signed-off-by: Kees Cook <kees@kernel.org>
> ---
> v2:
> - Only ask those who didn't use AI to report privately when unsure (James
>   Bottomley)
> v1: https://lore.kernel.org/all/20261217050604.i.756-kees@kernel.org/
>=20
>  Documentation/process/security-bugs.rst | 59 +++++++++++++------------
>  1 file changed, 31 insertions(+), 28 deletions(-)
>=20
> diff --git a/Documentation/process/security-bugs.rst b/Documentation/proc=
ess/security-bugs.rst
> index b37d9ed94f6e7..af1951379b2e5 100644
> --- a/Documentation/process/security-bugs.rst
> +++ b/Documentation/process/security-bugs.rst
> @@ -39,25 +39,27 @@ can be easily exploited, representing an imminent thr=
eat to many users.  Before
>  reporting, consider whether the issue actually crosses a trust boundary =
on such
>  a system.
> =20
> -**If you resorted to AI assistance to identify a bug, you must treat it =
as
> -public**. While you may have valid reasons to believe it is not, the sec=
urity
> -team's experience shows that bugs discovered this way systematically sur=
face
> -simultaneously across multiple researchers, often on the same day. Other=
s are
> -then likely to be already working on exploiting the same bug, so keeping=
 it
> -private would protect nobody, while handling it publicly lets everyone f=
ix it
> -quickly without wasting time in a needless embargo. This applies even wh=
en the
> -bug falls within the threat model: only the fix and its description are =
made
> -public, and reporters following this procedure will never be blamed for =
it. In
> -any case, do not publicly share a reproducer, as this could cause uninte=
nded
> -harm; just mention that one is available and maintainers might ask for it
> -privately if they need it, or better, send it upfront in a separate mess=
age to
> -maintainers only.
> -
> -If you are unsure whether an issue qualifies, err on the side of reporti=
ng
> -privately: the security team would rather triage a borderline report tha=
n miss
> -a real vulnerability.  Reporting ordinary bugs to the security list, how=
ever,
> -does not make them move faster and consumes triage capacity that other r=
eports
> -need.
> +**If you used AI assistance to identify a bug, you must treat it as publ=
ic,
> +and send a tested fix for it**. While you may have valid reasons to beli=
eve it
> +is not public, the security team's experience shows that bugs discovered=
 this
> +way systematically surface simultaneously across multiple researchers, o=
ften
> +on the same day. Others are then likely to be already working on exploit=
ing
> +the same bug, so keeping it private would protect nobody, while handling=
 it
> +publicly lets everyone fix it quickly without wasting time in a needless
> +embargo. A tool able to find a bug is almost always able to fix it (see =
"Send
> +a Fix" below), and the fix is posted publicly like any other fix (see "S=
ending
> +a fix"). This applies even when the bug falls within the threat model: o=
nly
> +the fix and its description are made public, and reporters following this
> +procedure will never be blamed for it. In any case, do not publicly shar=
e a
> +reproducer, as this could cause unintended harm; just mention that one is
> +available and maintainers might ask for it privately if they need it, or
> +better, send it upfront in a separate message to maintainers only.
> +
> +If you did not use AI to find the issue and are unsure whether it qualif=
ies,
> +err on the side of reporting privately: the security team would rather t=
riage a
> +borderline report than miss a real vulnerability.  Reporting ordinary or
> +AI-discovered bugs to the security list, however, does not make them move
> +faster and consumes triage capacity that other reports need.
> =20
>  Preparing your report
>  ---------------------
> @@ -122,8 +124,8 @@ In addition, the following information are highly des=
irable:
>      the issue appear. It is useful to share them, as they can be helpful=
 to
>      keep end users protected during the time it takes them to apply the =
fix.
> =20
> -Responsible use of AI to find bugs
> -----------------------------------
> +Responsible use of AI to find and fix bugs
> +------------------------------------------
> =20
>  A significant fraction of bug reports submitted to the security team are
>  actually the result of code reviews assisted by AI tools. While this can=
 be an
> @@ -161,13 +163,14 @@ handle:
>      report will be posted to a public list, the reproducer must only be
>      shared privately with the maintainers.
> =20
> -  * **Propose a Fix**: Many AI tools are actually better at writing code=
 than
> -    evaluating it. Please ask your tool to propose a fix and **test it**=
 before
> -    reporting the problem. If the fix cannot be tested because it relies=
 on
> -    rare hardware or almost extinct network protocols, the issue is like=
ly not
> -    a security bug. In any case, if a fix is proposed, it must adhere to
> -    Documentation/process/submitting-patches.rst and include a 'Fixes:' =
tag
> -    designating the commit that introduced the bug.
> +  * **Send a Fix**: Many AI tools are actually better at writing code th=
an
> +    evaluating it. Ask your tool to write a fix and **test it** before
> +    reporting the problem: a fix is required, as the procedure in
> +    Documentation/process/coding-assistants.rst describes. If the fix ca=
nnot be
> +    tested because it relies on rare hardware or almost extinct network
> +    protocols, the issue is likely not a security bug, but still worth f=
ixing.
> +    The fix must adhere to Documentation/process/submitting-patches.rst =
and
> +    include a 'Fixes:' tag designating the commit that introduced the bu=
g.
> =20
>  Failure to consider these points exposes your report to the risk of being
>  ignored.
>=20
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
>=20

--=20
<https://www.alejandro-colomar.es>

--tqmjqyktdvgzohr6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslkfwACgkQ64mZXMKQ
wqms4A/+NHhUVlUEGlgQ6j7j2m6UH1Od8zPbyp2nnnlRaop/LS8MWPRUd9TBLKTR
S/kbuKMq8KZJH5B2ptV7LK1FDi4ha5zhHeFD9R1WeEllmv/smUEX9rK7yXhBKS8N
hihnvQoS/uFH2gDN9xj3U5y3vjuNzFJon8lhbSARJIUMGktlpcIuPGdEBLVky8l/
Mb1hFbEQqHXf1grLQH3MfgMKdBIXlBUZhRvk87iBdZM1SNu9x8+qLIa6uQ7SMSnX
MiMxkjeq3RilGcb5WimQ+XNkoKrCiLwTWgHMGb1TCPiVepAwr9N1vv9d27/ZDthZ
ISyxZXuwoYAE+u/xp3tia27nwl6HtkTtRDrFrBZV5ZOTtp/lxb0y+94Ev0GCf8m0
phs2w057d1fjBh8/yu47vwlQS81KwOodFYg8vodmcaPhHzI7cuk4c3NwhefGr3gT
6bT9te6PqOCdARgKVbrfp4rFWlJpc/DxE7zcuzQJq6QBiJngnrTucMmW7RVfxHcY
9W6zrwGWycwup/g3TC8UcqT+lP3ckf3S8SbpK8m173pNNu7JU/vbu9WgU+gPIzfu
qxDQY23vD2lsEzxi/hAX2SmJf2BjyYsvHXQybmAFVk2larHYtdNwMpCWpmui+WoM
k4bJIlu1mvSJUClbgmlEtp5XnAbiGTt58TEiyPDrIobOMv87+Rc=
=4lJH
-----END PGP SIGNATURE-----

--tqmjqyktdvgzohr6--
