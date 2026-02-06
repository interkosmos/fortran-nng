! nng_http.f90
!
! Author:  Philipp Engel
! Licence: ISC
module nng_http
    !! Auto-generated Fortran 2018 interface bindings to `nng/http.h` of NNG v2.
    use :: nng
    use :: nng_util
    implicit none (type, external)
    private

    integer, parameter, public :: nng_http_status = c_int

    ! nng_http_status
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_CONTINUE                 = 100
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_SWITCHING                = 101
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_PROCESSING               = 102
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_OK                       = 200
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_CREATED                  = 201
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_ACCEPTED                 = 202
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_NOT_AUTHORITATIVE        = 203
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_NO_CONTENT               = 204
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_RESET_CONTENT            = 205
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_PARTIAL_CONTENT          = 206
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_MULTI_STATUS             = 207
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_ALREADY_REPORTED         = 208
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_IM_USED                  = 226
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_MULTIPLE_CHOICES         = 300
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_STATUS_MOVED_PERMANENTLY = 301
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_FOUND                    = 302
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_SEE_OTHER                = 303
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_NOT_MODIFIED             = 304
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_USE_PROXY                = 305
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_TEMPORARY_REDIRECT       = 307
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_PERMANENT_REDIRECT       = 308
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_BAD_REQUEST              = 400
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_UNAUTHORIZED             = 401
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_PAYMENT_REQUIRED         = 402
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_FORBIDDEN                = 403
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_NOT_FOUND                = 404
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_METHOD_NOT_ALLOWED       = 405
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_NOT_ACCEPTABLE           = 406
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_PROXY_AUTH_REQUIRED      = 407
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_REQUEST_TIMEOUT          = 408
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_CONFLICT                 = 409
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_GONE                     = 410
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_LENGTH_REQUIRED          = 411
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_PRECONDITION_FAILED      = 412
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_CONTENT_TOO_LARGE        = 413
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_URI_TOO_LONG             = 414
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_UNSUPPORTED_MEDIA_TYPE   = 415
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_RANGE_NOT_SATISFIABLE    = 416
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_EXPECTATION_FAILED       = 417
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_TEAPOT                   = 418
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_UNPROCESSABLE_ENTITY     = 422
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_LOCKED                   = 423
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_FAILED_DEPENDENCY        = 424
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_TOO_EARLY                = 425
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_UPGRADE_REQUIRED         = 426
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_PRECONDITION_REQUIRED    = 428
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_TOO_MANY_REQUESTS        = 429
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_HEADERS_TOO_LARGE        = 431
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_UNAVAIL_LEGAL_REASONS    = 451
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_INTERNAL_SERVER_ERROR    = 500
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_NOT_IMPLEMENTED          = 501
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_BAD_GATEWAY              = 502
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_SERVICE_UNAVAILABLE      = 503
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_GATEWAY_TIMEOUT          = 504
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_HTTP_VERSION_NOT_SUPP    = 505
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_VARIANT_ALSO_NEGOTIATES  = 506
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_INSUFFICIENT_STORAGE     = 507
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_LOOP_DETECTED            = 508
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_NOT_EXTENDED             = 510
    integer(nng_http_status), parameter, public :: NNG_HTTP_STATUS_NETWORK_AUTH_REQUIRED    = 511

    character(*), parameter, public :: NNG_HTTP_VERSION_1_0 = 'HTTP/1.0' // c_null_char
    character(*), parameter, public :: NNG_HTTP_VERSION_1_1 = 'HTTP/1.1' // c_null_char
    character(*), parameter, public :: NNG_HTTP_VERSION_2   = 'HTTP/2'   // c_null_char
    character(*), parameter, public :: NNG_HTTP_VERSION_3   = 'HTTP/3'   // c_null_char

    public :: nng_http_handler_func

    abstract interface
        ! void (*nng_http_handler_fun)(nng_http_conn *conn, void *arg, nng_aio *aio)
        subroutine nng_http_handler_func(conn, arg, aio) bind(c)
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: arg
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_handler_func
    end interface

    public :: nng_http_add_header
    public :: nng_http_client_alloc
    public :: nng_http_client_connect
    public :: nng_http_client_free
    public :: nng_http_client_free_
    public :: nng_http_client_get_tls
    public :: nng_http_client_set_tls
    public :: nng_http_close
    public :: nng_http_copy_body
    public :: nng_http_del_header
    public :: nng_http_get_body
    public :: nng_http_get_header
    public :: nng_http_get_header_
    public :: nng_http_get_method
    public :: nng_http_get_method_
    public :: nng_http_get_reason
    public :: nng_http_get_reason_
    public :: nng_http_get_status
    public :: nng_http_get_uri
    public :: nng_http_get_uri_
    public :: nng_http_get_version
    public :: nng_http_get_version_
    public :: nng_http_handler_alloc
    public :: nng_http_handler_alloc_directory
    public :: nng_http_handler_alloc_file
    public :: nng_http_handler_alloc_redirect
    public :: nng_http_handler_alloc_static
    public :: nng_http_handler_collect_body
    public :: nng_http_handler_free
    public :: nng_http_handler_free_
    public :: nng_http_handler_set_data
    public :: nng_http_handler_set_host
    public :: nng_http_handler_set_method
    public :: nng_http_handler_set_tree
    public :: nng_http_hijack
    public :: nng_http_local_address
    public :: nng_http_next_header
    public :: nng_http_peer_cert
    public :: nng_http_read
    public :: nng_http_read_all
    public :: nng_http_read_response
    public :: nng_http_remote_address
    public :: nng_http_reset
    public :: nng_http_server_add_handler
    public :: nng_http_server_del_handler
    public :: nng_http_server_error
    public :: nng_http_server_get_port
    public :: nng_http_server_get_tls
    public :: nng_http_server_hold
    public :: nng_http_server_release
    public :: nng_http_server_set_error_page
    public :: nng_http_server_set_tls
    public :: nng_http_server_start
    public :: nng_http_server_stop
    public :: nng_http_set_body
    public :: nng_http_set_header
    public :: nng_http_set_method
    public :: nng_http_set_status
    public :: nng_http_set_uri
    public :: nng_http_set_version
    public :: nng_http_transact
    public :: nng_http_write
    public :: nng_http_write_all
    public :: nng_http_write_request
    public :: nng_http_write_response

    interface
        ! nng_err nng_http_add_header(nng_http *conn, const char *key, const char *val)
        function nng_http_add_header(conn, key, val) bind(c, name='nng_http_add_header')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: conn
            character(c_char), intent(in)        :: key
            character(c_char), intent(in)        :: val
            integer(nng_err)                     :: nng_http_add_header
        end function nng_http_add_header

        ! nng_err nng_http_client_alloc(nng_http_client **clip, const nng_url *url)
        function nng_http_client_alloc(clip, url) bind(c, name='nng_http_client_alloc')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(out)       :: clip
            type(c_ptr), intent(in), value :: url
            integer(nng_err)               :: nng_http_client_alloc
        end function nng_http_client_alloc

        ! void nng_http_client_connect(nng_http_client *cli, nng_aio *aio)
        subroutine nng_http_client_connect(cli, aio) bind(c, name='nng_http_client_connect')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cli
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_client_connect

        ! void nng_http_client_free(nng_http_client *cli)
        subroutine nng_http_client_free_(cli) bind(c, name='nng_http_client_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cli
        end subroutine nng_http_client_free_

        ! nng_err nng_http_client_get_tls(nng_http_client *cli, nng_tls_config **cfgp)
        function nng_http_client_get_tls(cli, cfgp) bind(c, name='nng_http_client_get_tls')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cli
            type(c_ptr), intent(out)       :: cfgp
            integer(nng_err)               :: nng_http_client_get_tls
        end function nng_http_client_get_tls

        ! nng_err nng_http_client_set_tls(nng_http_client *cli, nng_tls_config *cfg)
        function nng_http_client_set_tls(cli, cfg) bind(c, name='nng_http_client_set_tls')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cli
            type(c_ptr), intent(in), value :: cfg
            integer(nng_err)               :: nng_http_client_set_tls
        end function nng_http_client_set_tls

        ! void nng_http_close(nng_http *conn)
        subroutine nng_http_close(conn) bind(c, name='nng_http_close')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
        end subroutine nng_http_close

        ! nng_err nng_http_copy_body(nng_http *conn, const void *data, size_t sz)
        function nng_http_copy_body(conn, data, sz) bind(c, name='nng_http_copy_body')
            import :: c_ptr, c_size_t, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: conn
            type(c_ptr),       intent(in), value :: data
            integer(c_size_t), intent(in), value :: sz
            integer(nng_err)                     :: nng_http_copy_body
        end function nng_http_copy_body

        ! void nng_http_del_header(nng_http *conn, const char *key)
        subroutine nng_http_del_header(conn, key) bind(c, name='nng_http_del_header')
            import :: c_char, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: conn
            character(c_char), intent(in)        :: key
        end subroutine nng_http_del_header

        ! void nng_http_get_body(nng_http *conn, void **datap, size_t *szp)
        subroutine nng_http_get_body(conn, datap, szp) bind(c, name='nng_http_get_body')
            import :: c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: conn
            type(c_ptr),       intent(out)       :: datap
            integer(c_size_t), intent(out)       :: szp
        end subroutine nng_http_get_body

        ! const char *nng_http_get_header(nng_http *conn, const char *key)
        function nng_http_get_header_(conn, key) bind(c, name='nng_http_get_header')
            import :: c_char, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: conn
            character(c_char), intent(in)        :: key
            type(c_ptr)                          :: nng_http_get_header_
        end function nng_http_get_header_

        ! const char *nng_http_get_method(nng_http *conn)
        function nng_http_get_method_(conn) bind(c, name='nng_http_get_method')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr)                    :: nng_http_get_method_
        end function nng_http_get_method_

        ! const char *nng_http_get_reason(nng_http *conn)
        function nng_http_get_reason_(conn) bind(c, name='nng_http_get_reason')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr)                    :: nng_http_get_reason_
        end function nng_http_get_reason_

        ! nng_http_status nng_http_get_status(nng_http *conn)
        function nng_http_get_status(conn) bind(c, name='nng_http_get_status')
            import :: c_ptr, nng_http_status
            implicit none
            type(c_ptr), intent(in), value :: conn
            integer(nng_http_status)       :: nng_http_get_status
        end function nng_http_get_status

        ! const char *nng_http_get_uri(nng_http *conn)
        function nng_http_get_uri_(conn) bind(c, name='nng_http_get_uri')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr)                    :: nng_http_get_uri_
        end function nng_http_get_uri_

        ! const char *nng_http_get_version(nng_http *conn)
        function nng_http_get_version_(conn) bind(c, name='nng_http_get_version')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr)                    :: nng_http_get_version_
        end function nng_http_get_version_

        ! nng_err nng_http_handler_alloc(nng_http_handler **hp, const char *uri, nng_http_handler_func cb)
        function nng_http_handler_alloc(hp, uri, cb) bind(c, name='nng_http_handler_alloc')
            import :: c_char, c_ptr, nng_err, nng_http_handler_func
            implicit none
            type(c_ptr),       intent(out)   :: hp
            character(c_char), intent(in)    :: uri
            procedure(nng_http_handler_func) :: cb
            integer(nng_err)                 :: nng_http_handler_alloc
        end function nng_http_handler_alloc

        ! nng_err nng_http_handler_alloc_directory(nng_http_handler **hp, const char *uri, const char *path)
        function nng_http_handler_alloc_directory(hp, uri, path) bind(c, name='nng_http_handler_alloc_directory')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(out) :: hp
            character(c_char), intent(in)  :: uri
            character(c_char), intent(in)  :: path
            integer(nng_err)               :: nng_http_handler_alloc_directory
        end function nng_http_handler_alloc_directory

        ! nng_err nng_http_handler_alloc_file(nng_http_handler **hp, const char *uri, const char *path)
        function nng_http_handler_alloc_file(hp, uri, path) bind(c, name='nng_http_handler_alloc_file')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(out) :: hp
            character(c_char), intent(in)  :: uri
            character(c_char), intent(in)  :: path
            integer(nng_err)               :: nng_http_handler_alloc_file
        end function nng_http_handler_alloc_file

        ! nng_err nng_http_handler_alloc_redirect(nng_http_handler **hp, const char *uri, nng_http_status status, const char *where)
        function nng_http_handler_alloc_redirect(hp, uri, status, where) bind(c, name='nng_http_handler_alloc_redirect')
            import :: c_char, c_ptr, nng_err, nng_http_status
            implicit none
            type(c_ptr),              intent(out)       :: hp
            character(c_char),        intent(in)        :: uri
            integer(nng_http_status), intent(in), value :: status
            character(c_char),        intent(in)        :: where
            integer(nng_err)                            :: nng_http_handler_alloc_redirect
        end function nng_http_handler_alloc_redirect

        ! nng_err nng_http_handler_alloc_static(nng_http_handler **hp, const char *uri, const void *data, size_t sz, const char *ctype)
        function nng_http_handler_alloc_static(hp, uri, data, sz, ctype) bind(c, name='nng_http_handler_alloc_static')
            import :: c_char, c_ptr, c_size_t, nng_err
            implicit none
            type(c_ptr),       intent(out)       :: hp
            character(c_char), intent(in)        :: uri
            type(c_ptr),       intent(in), value :: data
            integer(c_size_t), intent(in), value :: sz
            character(c_char), intent(in)        :: ctype
            integer(nng_err)                     :: nng_http_handler_alloc_static
        end function nng_http_handler_alloc_static

        ! void nng_http_handler_collect_body(nng_http_handler *h, bool want, size_t sz)
        subroutine nng_http_handler_collect_body(h, want, sz) bind(c, name='nng_http_handler_collect_body')
            import :: c_bool, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: h
            logical(c_bool),   intent(in), value :: want
            integer(c_size_t), intent(in), value :: sz
        end subroutine nng_http_handler_collect_body

        ! void nng_http_handler_free(nng_http_handler *h)
        subroutine nng_http_handler_free_(h) bind(c, name='nng_http_handler_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: h
        end subroutine nng_http_handler_free_

        ! void nng_http_handler_set_data(nng_http_handler *h, void *data, void (*dtor)(void *))
        subroutine nng_http_handler_set_data(h, data, fn) bind(c, name='nng_http_handler_set_data')
            import :: c_funptr, c_ptr
            implicit none
            type(c_ptr),    intent(in), value :: h
            type(c_ptr),    intent(in), value :: data
            type(c_funptr), intent(in), value :: fn
        end subroutine nng_http_handler_set_data

        ! void nng_http_handler_set_host(nng_http_handler *h, const char *host)
        subroutine nng_http_handler_set_host(h, host) bind(c, name='nng_http_handler_set_host')
            import :: c_char, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: h
            character(c_char), intent(in)        :: host
        end subroutine nng_http_handler_set_host

        ! void nng_http_handler_set_method(nng_http_handler *h, const char *method)
        subroutine nng_http_handler_set_method(h, method) bind(c, name='nng_http_handler_set_method')
            import :: c_char, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: h
            character(c_char), intent(in)        :: method
        end subroutine nng_http_handler_set_method

        ! void nng_http_handler_set_tree(nng_http_handler *h)
        subroutine nng_http_handler_set_tree(h) bind(c, name='nng_http_handler_set_tree')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: h
        end subroutine nng_http_handler_set_tree

        ! nng_err nng_http_hijack(nng_http *conn)
        function nng_http_hijack(conn) bind(c, name='nng_http_hijack')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: conn
            integer(nng_err)               :: nng_http_hijack
        end function nng_http_hijack

        ! nng_err nng_http_local_address(nng_http *conn, nng_sockaddr *addrp)
        function nng_http_local_address(conn, addrp) bind(c, name='nng_http_local_address')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: addrp
            integer(nng_err)               :: nng_http_local_address
        end function nng_http_local_address

        ! bool nng_http_next_header(nng_http *conn, const char **key, const char **val, void **ptr)
        function nng_http_next_header(conn, key, val, ptr) bind(c, name='nng_http_next_header')
            import :: c_bool, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(out)       :: key
            type(c_ptr), intent(out)       :: val
            type(c_ptr), intent(out)       :: ptr
            logical(c_bool)                :: nng_http_next_header
        end function nng_http_next_header

        ! nng_err nng_http_peer_cert(nng_http *conn, nng_tls_cert **certp)
        function nng_http_peer_cert(conn, certp) bind(c, name='nng_http_peer_cert')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(out)       :: certp
            integer(nng_err)               :: nng_http_peer_cert
        end function nng_http_peer_cert

        ! void nng_http_read(nng_http *conn, nng_aio *aio)
        subroutine nng_http_read(conn, aio) bind(c, name='nng_http_read')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_read

        ! void nng_http_read_all(nng_http *conn, nng_aio *aio)
        subroutine nng_http_read_all(conn, aio) bind(c, name='nng_http_read_all')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_read_all

        ! void nng_http_read_response(nng_http *conn, nng_aio *aio)
        subroutine nng_http_read_response(conn, aio) bind(c, name='nng_http_read_response')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_read_response

        ! nng_err nng_http_remote_address(nng_http *conn, nng_sockaddr *addrp)
        function nng_http_remote_address(conn, addrp) bind(c, name='nng_http_remote_address')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: addrp
            integer(nng_err)               :: nng_http_remote_address
        end function nng_http_remote_address

        ! void nng_http_reset(nng_http *conn)
        subroutine nng_http_reset(conn) bind(c, name='nng_http_reset')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
        end subroutine nng_http_reset

        ! nng_err nng_http_server_add_handler(nng_http_server *srv, nng_http_handler *h)
        function nng_http_server_add_handler(srv, h) bind(c, name='nng_http_server_add_handler')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: srv
            type(c_ptr), intent(in), value :: h
            integer(nng_err)               :: nng_http_server_add_handler
        end function nng_http_server_add_handler

        ! nng_err nng_http_server_del_handler(nng_http_server *srv, nng_http_handler *h)
        function nng_http_server_del_handler(srv, h) bind(c, name='nng_http_server_del_handler')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: srv
            type(c_ptr), intent(in), value :: h
            integer(nng_err)               :: nng_http_server_del_handler
        end function nng_http_server_del_handler

        ! nng_err nng_http_server_error(nng_http_server *srv, nng_http *conn)
        function nng_http_server_error(srv, conn) bind(c, name='nng_http_server_error')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: srv
            type(c_ptr), intent(in), value :: conn
            integer(nng_err)               :: nng_http_server_error
        end function nng_http_server_error

        ! nng_err nng_http_server_get_port(nng_http_server *srv, int *port)
        function nng_http_server_get_port(srv, port) bind(c, name='nng_http_server_get_port')
            import :: c_int, c_ptr, nng_err
            implicit none
            type(c_ptr),    intent(in), value :: srv
            integer(c_int), intent(out)       :: port
            integer(nng_err)                  :: nng_http_server_get_port
        end function nng_http_server_get_port

        ! nng_err nng_http_server_get_tls(nng_http_server *srv, nng_tls_config **cfgp)
        function nng_http_server_get_tls(srv, cfgp) bind(c, name='nng_http_server_get_tls')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: srv
            type(c_ptr), intent(out)       :: cfgp
            integer(nng_err)               :: nng_http_server_get_tls
        end function nng_http_server_get_tls

        ! nng_err nng_http_server_hold(nng_http_server **srvp, const nng_url *url)
        function nng_http_server_hold(srvp, url) bind(c, name='nng_http_server_hold')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(out)       :: srvp
            type(c_ptr), intent(in), value :: url
            integer(nng_err)               :: nng_http_server_hold
        end function nng_http_server_hold

        ! void nng_http_server_release(nng_http_server *srv)
        subroutine nng_http_server_release(srv) bind(c, name='nng_http_server_release')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: srv
        end subroutine nng_http_server_release

        ! nng_err nng_http_server_set_error_page(nng_http_server *srv, nng_http_status status, const char *body)
        function nng_http_server_set_error_page(srv, status, body) bind(c, name='nng_http_server_set_error_page')
            import :: c_char, c_ptr, nng_err, nng_http_status
            implicit none
            type(c_ptr),              intent(in), value :: srv
            integer(nng_http_status), intent(in), value :: status
            character(c_char),        intent(in)        :: body
            integer(nng_err)                            :: nng_http_server_set_error_page
        end function nng_http_server_set_error_page

        ! nng_err nng_http_server_set_tls(nng_http_server *srv, nng_tls_config *cfg)
        function nng_http_server_set_tls(srv, cfg) bind(c, name='nng_http_server_set_tls')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: srv
            type(c_ptr), intent(in), value :: cfg
            integer(nng_err)               :: nng_http_server_set_tls
        end function nng_http_server_set_tls

        ! nng_err nng_http_server_start(nng_http_server *srv)
        function nng_http_server_start(srv) bind(c, name='nng_http_server_start')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: srv
            integer(nng_err)               :: nng_http_server_start
        end function nng_http_server_start

        ! void nng_http_server_stop(nng_http_server *srv)
        subroutine nng_http_server_stop(srv) bind(c, name='nng_http_server_stop')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: srv
        end subroutine nng_http_server_stop

        ! void nng_http_set_body(nng_http *conn, void *data, size_t sz)
        subroutine nng_http_set_body(conn, data, sz) bind(c, name='nng_http_set_body')
            import :: c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: conn
            type(c_ptr),       intent(in), value :: data
            integer(c_size_t), intent(in), value :: sz
        end subroutine nng_http_set_body

        ! nng_err nng_http_set_header(nng_http *conn, const char *key, const char *val)
        function nng_http_set_header(conn, key, val) bind(c, name='nng_http_set_header')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: conn
            character(c_char), intent(in)        :: key
            character(c_char), intent(in)        :: val
            integer(nng_err)                     :: nng_http_set_header
        end function nng_http_set_header

        ! void nng_http_set_method(nng_http *conn, const char *method)
        subroutine nng_http_set_method(conn, method) bind(c, name='nng_http_set_method')
            import :: c_char, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: conn
            character(c_char), intent(in)        :: method
        end subroutine nng_http_set_method

        ! void nng_http_set_status(nng_http *conn, nng_http_status status, const char *reason)
        subroutine nng_http_set_status(conn, status, reason) bind(c, name='nng_http_set_status')
            import :: c_char, c_ptr, nng_http_status
            implicit none
            type(c_ptr),              intent(in), value :: conn
            integer(nng_http_status), intent(in), value :: status
            character(c_char),        intent(in)        :: reason
        end subroutine nng_http_set_status

        ! nng_err nng_http_set_uri(nng_http *conn, const char *uri, const char *query)
        function nng_http_set_uri(conn, uri, query) bind(c, name='nng_http_set_uri')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: conn
            character(c_char), intent(in)        :: uri
            character(c_char), intent(in)        :: query
            integer(nng_err)                     :: nng_http_set_uri
        end function nng_http_set_uri

        ! nng_err nng_http_set_version(nng_http *conn, const char *version)
        function nng_http_set_version(conn, version) bind(c, name='nng_http_set_version')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: conn
            character(c_char), intent(in)        :: version
            integer(nng_err)                     :: nng_http_set_version
        end function nng_http_set_version

        ! void nng_http_transact(nng_http *conn, nng_aio *aio)
        subroutine nng_http_transact(conn, aio) bind(c, name='nng_http_transact')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_transact

        ! void nng_http_write(nng_http *conn, nng_aio *aio)
        subroutine nng_http_write(conn, aio) bind(c, name='nng_http_write')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_write

        ! void nng_http_write_all(nng_http *conn, nng_aio *aio)
        subroutine nng_http_write_all(conn, aio) bind(c, name='nng_http_write_all')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_write_all

        ! void nng_http_write_request(nng_http *conn, nng_aio *aio)
        subroutine nng_http_write_request(conn, aio) bind(c, name='nng_http_write_request')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_write_request

        ! void nng_http_write_response(nng_http *conn, nng_aio *aio)
        subroutine nng_http_write_response(conn, aio) bind(c, name='nng_http_write_response')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: conn
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_http_write_response
    end interface
contains
    ! void nng_http_client_free(nng_http_client *cli)
    subroutine nng_http_client_free(cli)
        type(c_ptr), intent(inout) :: cli

        if (.not. c_associated(cli)) return
        call nng_http_client_free_(cli)
        cli = c_null_ptr
    end subroutine nng_http_client_free

    ! const char *nng_http_get_header(nng_http *conn, const char *key)
    function nng_http_get_header(conn, key) result(str)
        type(c_ptr),  intent(inout) :: conn
        character(*), intent(in)    :: key
        character(:), allocatable   :: str

        type(c_ptr) :: ptr

        ptr = nng_http_get_header_(conn, f_c_str(key))
        call c_f_str_ptr(ptr, str)
    end function nng_http_get_header

    ! const char *nng_http_get_method(nng_http *conn)
    function nng_http_get_method(conn) result(str)
        type(c_ptr), intent(inout) :: conn
        character(:), allocatable  :: str

        type(c_ptr) :: ptr

        ptr = nng_http_get_method_(conn)
        call c_f_str_ptr(ptr, str)
    end function nng_http_get_method

    ! const char *nng_http_get_reason(nng_http *conn)
    function nng_http_get_reason(conn) result(str)
        type(c_ptr), intent(inout) :: conn
        character(:), allocatable  :: str

        type(c_ptr) :: ptr

        ptr = nng_http_get_reason_(conn)
        call c_f_str_ptr(ptr, str)
    end function nng_http_get_reason

    ! const char *nng_http_get_uri(nng_http *conn)
    function nng_http_get_uri(conn) result(str)
        type(c_ptr), intent(inout) :: conn
        character(:), allocatable  :: str

        type(c_ptr) :: ptr

        ptr = nng_http_get_uri_(conn)
        call c_f_str_ptr(ptr, str)
    end function nng_http_get_uri

    ! const char *nng_http_get_version(nng_http *conn)
    function nng_http_get_version(conn) result(str)
        type(c_ptr), intent(inout) :: conn
        character(:), allocatable  :: str

        type(c_ptr) :: ptr

        ptr = nng_http_get_version_(conn)
        call c_f_str_ptr(ptr, str)
    end function nng_http_get_version

    ! void nng_http_handler_free(nng_http_handler *h)
    subroutine nng_http_handler_free(h)
        type(c_ptr), intent(inout) :: h

        if (.not. c_associated(h)) return
        call nng_http_handler_free_(h)
        h = c_null_ptr
    end subroutine nng_http_handler_free
end module nng_http
